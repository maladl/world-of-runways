extends Node3D

const HEIGHT_M := 456.0 # 1440 px at the art review's 120 px / 38 m
const Traffic = preload("res://azores/traffic.gd")
const Review = preload("res://azores/review.gd")
const FlightHUD = preload("res://azores/flight_hud.gd")
var data: Dictionary
var review := Review.new()
var sim: Traffic
var level_now := 1
var hud := FlightHUD.new()
var elapsed := 0.0
var selected: Node3D
var rate := 1
const DRAG_DISTANCE := 20.0
@onready var arrival: Node3D = $Arrival
@onready var plane: Node3D = $Outbound
@onready var tug: Node3D = $Tug
@onready var camera: Camera3D = $Camera
@onready var departure_props := propellers(plane)
@onready var arrival_props := propellers(arrival)

func propellers(model: Node3D) -> Array[Node3D]:
    return [model.find_child("Propeller_L",true,false) as Node3D,
            model.find_child("Propeller_R",true,false) as Node3D]

func spin(hubs: Array[Node3D], phase: float) -> void:
    # The two six-blade assemblies are mirrored in the source GLB.
    hubs[0].rotation.z = phase
    hubs[1].rotation.z = -phase

func _ready() -> void:
    var env := Environment.new()
    env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
    env.ambient_light_color = Color("#dceaff")
    env.ambient_light_energy = 0.29
    camera.environment = env
    data = JSON.parse_string(FileAccess.get_file_as_string("res://azores/layout.json"))
    var ground := $Airfield.get_active_material(0) as ShaderMaterial
    ground.set_shader_parameter("runway_half_width", data.runway_width/2.0)
    ground.set_shader_parameter("runway_end", float(data.runway_end))
    review.measure(plane)
    reset(0)
    add_child(hud)
    hud.order.connect(choose)
    hud.pick.connect(select_aircraft)
    update_hud()
    if "--check" in OS.get_cmdline_user_args():
        var passed := review.checks(plane,data)
        print("Checks passed: ",passed)
        get_tree().quit(0 if passed else 1)
        return
    if "--capture" in OS.get_cmdline_user_args():
        hud.visible = false
        capture()

func zoom_to(level: int) -> void:
    level_now = level
    camera.size = HEIGHT_M / level
    camera.position = Vector3(0,390,0) if level == 1 else Vector3(-112,390,40)

func reset(scenario: int) -> void:
    hud.dragging = false
    sim = Traffic.new(data, review.hull, scenario)
    selected = null
    elapsed = 0.0
    rate = 1
    sync_models()

func select_aircraft(aircraft: Node3D) -> void:
    selected = aircraft
    update_hud()

func choose(cmd: String) -> void:
    match cmd:
        "zoom": zoom_to(3-level_now)
        "time": rate = 5-rate
        "scenario": reset(1-sim.scenario)
        "retry": reset(sim.scenario)
        _: sim.command(cmd)

func update_hud() -> void:
    if selected != null and not selected.visible:
        selected = null
    hud.refresh(sim,camera,selected,arrival,level_now,rate)

func place(model: Node3D, pose: Transform2D, height: float) -> void:
    model.position = Vector3(pose.origin.x,height,pose.origin.y)
    model.rotation.y = -pose.get_rotation()

func _process(delta: float) -> void:
    if not hud.visible or "--capture" in OS.get_cmdline_user_args():
        return
    var move := Vector2(
        int(Input.is_physical_key_pressed(KEY_D)) - int(Input.is_physical_key_pressed(KEY_A)),
        int(Input.is_physical_key_pressed(KEY_S)) - int(Input.is_physical_key_pressed(KEY_W)))
    if move != Vector2.ZERO:
        pan_camera(-move.normalized()*get_viewport().get_visible_rect().size.y*0.55*minf(delta,0.1))
    elapsed += minf(delta,0.1)*rate
    while elapsed >= Traffic.DT:
        var previous := sim.state
        sim.step()
        if previous != sim.state and sim.state == Traffic.State.HOLD:
            # Show the full approach countdown before consuming another tick.
            rate = 1
            elapsed = 0.0
            break
        elapsed -= Traffic.DT
    sync_models()
    update_hud()

func sync_models() -> void:
    spin(departure_props,sim.outbound_phase)
    spin(arrival_props,sim.inbound_phase)
    place(tug, sim.tug_pose(), 0)
    place(plane, sim.outbound(sim.distance), sim.height_out())
    plane.visible = not sim.events.has("departed")
    arrival.visible = sim.arriving
    place(arrival, sim.inbound(), sim.height_in())

func pan_camera(offset: Vector2) -> void:
    var view := get_viewport().get_visible_rect().size
    var metres := camera.size/view.y
    # Keep the entire field in the overview, with room to inspect its edges.
    var limit := view * (HEIGHT_M-camera.size) / (2*view.y) + Vector2(56,52)
    var pos := Vector2(camera.position.x,camera.position.z) - offset*metres
    pos = pos.clamp(-limit,limit)
    camera.position = Vector3(pos.x,390,pos.y)

func begin_drag(at: Vector2) -> void:
    hud.drag_origin = at
    hud.cursor = at
    hud.dragging = true

func _input(event: InputEvent) -> void:
    if not hud.visible or sim == null:
        return
    if event is InputEventMouseMotion and hud.dragging:
        hud.cursor = event.position
        return
    if not event is InputEventMouseButton or event.button_index != MOUSE_BUTTON_LEFT:
        return
    if event.pressed:
        # Capture the label before the GUI sees the press. It can move or
        # disappear while the pointer is down as the aircraft enters view.
        if sim.can_vector() and ((hud.tag.visible and hud.tag.get_global_rect().has_point(event.position)) or
                (selected == arrival and hud.card.visible and
                (hud.status.get_global_rect().has_point(event.position) or hud.callsign.get_global_rect().has_point(event.position)))):
            begin_drag(event.position)
            get_viewport().set_input_as_handled()
    elif hud.dragging:
        hud.dragging = false
        if event.position.distance_to(hud.drag_origin) >= DRAG_DISTANCE:
            var target := camera.project_ray_origin(event.position)
            sim.redirect(Vector2(target.x,target.z))
        else:
            select_aircraft(arrival)
        get_viewport().set_input_as_handled()

func _unhandled_input(event: InputEvent) -> void:
    if event is InputEventMouseMotion:
        if event.button_mask & MOUSE_BUTTON_MASK_RIGHT:
            pan_camera(event.relative)
        return
    if not event is InputEventMouseButton or not event.pressed:
        return
    if event.button_index == MOUSE_BUTTON_LEFT:
        var nearest: Node3D
        var best := 52.0 * level_now
        for model in [plane,arrival]:
            if model.visible:
                var gap: float = event.position.distance_to(camera.unproject_position(model.global_position))
                if gap < best:
                    best = gap
                    nearest = model
        if nearest == arrival and sim.can_vector():
            begin_drag(event.position)
        else:
            select_aircraft(nearest)
    elif event.button_index == MOUSE_BUTTON_WHEEL_UP and level_now == 1:
        var delta: Vector2 = event.position - get_viewport().get_visible_rect().size/2
        level_now = 2
        camera.size = HEIGHT_M / level_now
        pan_camera(-delta)
    elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
        zoom_to(1)

func _unhandled_key_input(event: InputEvent) -> void:
    if not event.is_pressed() or event.echo:
        return
    if event.keycode == KEY_ESCAPE:
        hud.dragging = false
        select_aircraft(null)
    elif event.keycode in [KEY_1,KEY_2]:
        zoom_to(1 if event.keycode == KEY_1 else 2)

func capture() -> void:
    print("Launch mode ",get_window().mode," window ",get_window().size," viewport ",get_viewport().get_visible_rect().size)
    for level in [1,2]:
        zoom_to(level)
        for i in 4:
            await RenderingServer.frame_post_draw
        var frame := get_viewport().get_texture().get_image()
        var path := OS.get_cmdline_user_args()[-1] + "/stand-%dx.png" % level
        print("frame ",frame.get_size()," ",frame.save_png(path))
        var center := Vector2i(camera.unproject_position(plane.position))
        print("center ",center)
        var crop := frame.get_region(Rect2i(center - Vector2i(225,225),Vector2i(450,450)))
        print("crop ",crop.save_png(path.replace("stand-","detail-")))
        frame.resize(960,540,Image.INTERPOLATE_LANCZOS)
        frame.save_png(path.replace("stand-","overview-"))
    var folder := OS.get_cmdline_user_args()[-1]
    hud.visible = true
    zoom_to(1)
    if "--steer" in OS.get_cmdline_user_args():
        reset(1)
        choose("assign27" if "--rwy27" in OS.get_cmdline_user_args() else "assign")
        for i in 6000:
            sim.step()
            if sim.arriving:
                break
        sync_models()
        select_aircraft(plane)
        await snapshot(folder + "/offer")
        for i in 230:
            sim.step()
        sim.redirect(Vector2(232,75))
        sim.command("takeoff")
        for i in 290:
            sim.step()
        sync_models()
        select_aircraft(arrival)
        await snapshot(folder + "/steer")
        sim.redirect(Vector2(120,5))
        for i in 120:
            sim.step()
        sim.command("land09" if sim.direction == -1 else "land27")
        sync_models()
        update_hud()
        await snapshot(folder + "/changed")
        for i in 18000:
            sim.step()
            if not sim.result.is_empty():
                break
        sync_models()
        update_hud()
        await snapshot(folder + "/finish")
        get_tree().quit()
        return
    reset(0)
    update_hud()
    await snapshot(folder + "/play")
    select_aircraft(plane)
    await snapshot(folder + "/selected")
    choose("assign27" if "--rwy27" in OS.get_cmdline_user_args() else "assign")
    while sim.distance < sim.first + sim.arc/2:
        sim.step()
    zoom_to(2)
    sync_models()
    update_hud()
    await snapshot(folder + "/turn")
    while sim.state != Traffic.State.TAXI:
        sim.step()
    sync_models()
    update_hud()
    await snapshot(folder + "/released")
    for i in 240:
        sim.step()
    sync_models()
    update_hud()
    await snapshot(folder + "/taxi")
    while sim.state != Traffic.State.HOLD:
        sim.step()
    zoom_to(1)
    sync_models()
    update_hud()
    await snapshot(folder + "/holding")
    sim.command("takeoff")
    var takeoff_tick := sim.tick
    while sim.state == Traffic.State.ENTERING:
        sim.step()
    sync_models()
    zoom_to(2)
    camera.position = Vector3(-199*sim.direction,390,-87)
    select_aircraft(null)
    await snapshot(folder + "/runway-scale")
    zoom_to(1)
    while sim.tick < takeoff_tick + 60*16:
        sim.step()
    sync_models()
    select_aircraft(arrival)
    await snapshot(folder + "/traffic")
    while sim.state != Traffic.State.CLEAR and sim.result.is_empty():
        sim.step()
    sync_models()
    update_hud()
    await snapshot(folder + "/climb")
    while not sim.exited and sim.result.is_empty() and sim.tick < 18000:
        sim.step()
    sync_models()
    update_hud()
    await snapshot(folder + "/exit")
    zoom_to(2)
    camera.position = Vector3(-112,390,40)
    for stage in ["turn-in","parked","shutdown"]:
        while sim.result.is_empty() and sim.tick < 27000:
            sim.step()
            if stage == "turn-in" and sim.inbound_exit >= sim.stand_turn + sim.arc/2:
                break
            if sim.events.has(stage):
                break
        sync_models()
        update_hud()
        await snapshot(folder + "/" + stage)
    get_tree().quit()

func snapshot(path: String) -> void:
    for i in 4:
        await RenderingServer.frame_post_draw
    var frame := get_viewport().get_texture().get_image()
    print("Snapshot ",path," ",frame.save_png(path+".png"))
    frame.resize(960,540,Image.INTERPOLATE_LANCZOS)
    frame.save_png(path+"-small.png")
