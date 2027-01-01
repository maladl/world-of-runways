extends SceneTree
# Run from the project root: godot --headless -s azores/controls_check.gd
var game
var failed := false

func _initialize() -> void:
    call_deferred("run")

func check(condition: bool, label: String) -> void:
    print("PASS " if condition else "FAIL ",label)
    if not condition:
        failed = true

func click(at: Vector2) -> void:
    for down in [true,false]:
        var event := InputEventMouseButton.new()
        event.button_index = MOUSE_BUTTON_LEFT
        event.position = at
        event.global_position = at
        event.pressed = down
        root.push_input(event,true)
    game.update_hud()
    await process_frame
    await process_frame

func hold_key(code: Key, pressed: bool) -> void:
    var key := InputEventKey.new()
    key.physical_keycode = code
    key.keycode = code
    key.pressed = pressed
    Input.parse_input_event(key)
    Input.flush_buffered_events()

func check_pan(level: int) -> void:
    game.zoom_to(level)
    var directions := {KEY_W:Vector3.FORWARD, KEY_A:Vector3.LEFT, KEY_S:Vector3.BACK, KEY_D:Vector3.RIGHT}
    for key in directions:
        var origin: Vector3 = game.camera.position
        hold_key(key,true)
        game._process(0.05)
        hold_key(key,false)
        var moved: Vector3 = game.camera.position - origin
        check(moved.dot(directions[key]) > 0, "%s at %dx" % [OS.get_keycode_string(key),level])
    game.pan_camera(Vector2(-1e6,-1e6))
    var edge: Vector3 = game.camera.position
    game.pan_camera(Vector2(-100,-100))
    check(game.camera.position == edge, "bounded pan at %dx" % level)

func run() -> void:
    game = load("res://azores/stand.tscn").instantiate()
    root.add_child(game)
    game.set_process(false)
    await process_frame
    await process_frame
    var hud = game.hud
    var camera = game.camera
    check_pan(1)
    check_pan(2)
    game.zoom_to(1)
    game.update_hud()
    check(hud.runway_badge.visible and hud.runway_name.text.contains("09"),"runway 09 reference")
    check(hud.buttons.scenario.text.contains("9 s") and hud.summary.text.contains("19 s"),"arrival choices labelled")
    await click(hud.buttons.scenario.get_global_rect().get_center())
    check(game.sim.scenario == 1 and is_equal_approx(game.sim.seconds_to_touchdown(),9.0),"restart with 9 s arrival")
    await click(hud.buttons.scenario.get_global_rect().get_center())
    check(game.sim.scenario == 0 and is_equal_approx(game.sim.seconds_to_touchdown(),19.0),"restart with 19 s arrival")
    var point = camera.unproject_position(game.plane.position)
    await click(point)
    check(hud.card.visible and hud.buttons.assign.is_visible_in_tree() and hud.card.get_rect().end.y < point.y,"stand menu opens above aircraft")
    await click(hud.buttons.assign.get_global_rect().get_center())
    check(game.sim.state == game.Traffic.State.PUSH,"assignment starts pushback")
    check(game.plane.global_basis.z.z < -0.99,"parked nose-in")
    var parked: Vector3 = game.plane.position
    game._process(0.1)
    check(game.plane.position.z < parked.z,"moves tail first")
    game.zoom_to(2)
    var fixed = camera.position
    for i in 1800:
        game._process(0.1)
        if game.sim.state == game.Traffic.State.HOLD:
            break
    check(game.sim.state == game.Traffic.State.HOLD and camera.position == fixed and game.level_now == 2,"no camera motion or zoom reset through taxi and hold")
    check(game.sim.events.push_stop < game.sim.events.disconnect and game.sim.events.disconnect < game.sim.events.taxi,"disconnect and tug clearance precede taxi")
    game.zoom_to(1)
    game.update_hud()
    await process_frame
    await process_frame
    check(hud.buttons.line.is_visible_in_tree() and hud.buttons.takeoff.is_visible_in_tree() and not hud.tag.get_rect().intersects(hud.card.get_rect()),"hold options clear of inbound tag")
    await click(hud.tag.get_global_rect().get_center())
    check(game.selected == game.arrival and hud.buttons.slow.is_visible_in_tree(),"offscreen approach selection")
    await click(hud.buttons.slow.get_global_rect().get_center())
    check(game.sim.inbound_speed == 0.7,"slow by button")
    check(game.sim.seconds_to_touchdown() > 19.0,"live ETA accounts for approach speed")
    for i in 250:
        game._process(0.1)
        if game.sim.inbound_x > -380:
            break
    await click(Vector2(1150,760))
    check(not hud.card.visible,"empty click closes menu")
    point = camera.unproject_position(game.arrival.position)
    await click(point)
    check(game.selected == game.arrival and hud.buttons.fast.is_visible_in_tree() and hud.card.get_rect().end.y < point.y,"arrival selection and speed menu")
    await click(camera.unproject_position(game.plane.position))
    check(game.selected == game.plane and hud.buttons.line.is_visible_in_tree() and not hud.buttons.slow.is_visible_in_tree(),"switch to departure")
    await click(hud.buttons.line.get_global_rect().get_center())
    check(game.sim.state == game.Traffic.State.ENTERING,"line up by button")
    game.reset(0)
    game.choose("assign")
    var max_error := 0.0
    for i in 10000:
        if game.sim.state == game.Traffic.State.PUSH:
            var nose: Vector2 = game.sim.outbound(game.sim.distance) * Vector2(0,-game.data.nose_offset)
            var bar: Vector2 = game.sim.tug_pose() * Vector2(0,game.data.tow_length + game.data.tug_half_length)
            max_error = maxf(max_error,bar.distance_to(nose))
        if game.sim.state == game.Traffic.State.HOLD:
            game.choose("takeoff")
        game.sim.step()
        if game.sim.state == game.Traffic.State.CLEAR:
            break
    check(max_error < 0.001,"towbar tracks nose anchor through reverse turn")
    game.sync_models()
    check(game.sim.events.has("runway_clear") and game.plane.visible and game.plane.position.y > 0,"aircraft visible beyond runway")
    for i in 600:
        game.sim.step()
    game.sync_models()
    check(not game.plane.visible and game.plane.position.x > 500,"departure leaves the camera area before hiding")
    game.reset(0)
    game.update_hud()
    await click(camera.unproject_position(game.plane.position))
    await click(hud.buttons.assign27.get_global_rect().get_center())
    check(game.sim.direction == -1 and hud.runway_name.text.contains("27"),"select runway 27 by button")
    for i in 9000:
        if game.sim.events.has("taxi"):
            break
        game.sim.step()
        if game.sim.outbound_phase != 0.0:
            check(false,"propellers moved before tug clearance")
            break
    for i in 9000:
        if game.sim.state == game.Traffic.State.HOLD:
            break
        game.sim.step()
    game.sync_models()
    check(game.sim.state == game.Traffic.State.HOLD and game.plane.position.x > 200 and game.arrival.position.x > 320,"27 holds at east end with traffic from east")
    for hub in game.departure_props + game.arrival_props:
        var before: Basis = hub.basis
        game.sim.step()
        game.sync_models()
        check(not before.is_equal_approx(hub.basis),"propeller spins " + str(hub.get_path()))
    game.choose("takeoff")
    for i in 16000:
        game.sim.step()
        if game.sim.exited:
            break
    game.sync_models()
    check(game.sim.result == "" and game.plane.position.x < -500 and game.arrival.position.x < -200 and game.arrival.global_basis.z.x < -0.99,"27 departs west and arrival exits facing east")
    for i in 9000:
        game.sim.step()
        if game.sim.result != "":
            break
    game.sync_models()
    check(game.sim.events.has("shutdown") and game.arrival.position.is_equal_approx(parked) and game.arrival.global_basis.z.z < -0.99,"AZ 215 parked nose-in with engines off")
    game.reset(0)
    check(not game.arrival.visible and game.sim.events.is_empty() and game.plane.position.is_equal_approx(parked),"retry clears arrival and restores stand")
    for scenario in [0, 1]:
        game.reset(scenario)
        game.choose("assign27")
        game.update_hud()
        await click(hud.buttons.time.get_global_rect().get_center())
        check(game.rate == 4, "4x button enabled")
        for i in 200:
            game._process(0.093)
            if game.sim.state == game.Traffic.State.HOLD:
                break
        check(game.rate == 1 and game.sim.state == game.Traffic.State.HOLD and is_equal_approx(game.sim.seconds_to_touchdown(), game.data.approach_seconds[scenario]), "full countdown at 1x after fast taxi")
    for level in [1,2]:
        for visible_plane in [false,true]:
            game.reset(1)
            game.zoom_to(level)
            game.choose("assign27" if level == 2 else "assign")
            for i in 6000:
                game.sim.step()
                if game.sim.arriving:
                    break
            if visible_plane:
                for i in 270:
                    game.sim.step()
                if level == 2:
                    game.pan_camera(Vector2(-10000,10000))
            game.sync_models()
            game.select_aircraft(game.plane)
            await process_frame
            var at: Vector2 = camera.unproject_position(game.arrival.position) if visible_plane else hud.tag.get_global_rect().get_center()
            check(root.get_visible_rect().has_point(at) and hud.tag.visible != visible_plane,"steering target visible at %dx" % level)
            var offset := Vector2(-110 if level == 2 else 110,165)
            await drag_to(at,offset)
            check(game.sim.route != null and game.sim.can_vector(),"drag steer at %dx from aircraft %s" % [level,visible_plane])
            if game.sim.route == null:
                quit(1)
                return
            var goal: Vector2 = game.sim.route.waypoint
            check(camera.unproject_position(Vector3(goal.x,0,goal.y)).distance_to(at+offset) < 1,"target follows mouse release")
            for i in 25:
                game.sim.step()
            game.sync_models()
            game.update_hud()
            await process_frame
            var here: Vector2 = camera.unproject_position(game.arrival.position)
            if hud.tag.visible:
                here = hud.tag.get_global_rect().get_center()
            else:
                check(hud.arrow.visible and (hud.arrow.points[1]-hud.arrow.points[0]).normalized().dot(-game.sim.inbound().y) > 0.999,"heading arrow tracks nose")
            await drag_to(here,Vector2(-140 if level == 2 else 140,0))
            check(game.sim.events.redirect == game.sim.tick and game.sim.route.waypoint != goal,"horizontal re-drag during turn")
            var point_goal: Vector2 = game.sim.route.waypoint
            var closest := INF
            game.choose("takeoff")
            for i in 14000:
                game.sim.step()
                closest = minf(closest,game.sim.inbound().origin.distance_to(point_goal))
                if not game.sim.result.is_empty():
                    break
            check(closest < 1.5 and game.sim.events.has("rejoin") and game.sim.events.has("shutdown"),"flies to release point then rejoins and parks")
    game.reset(1)
    game.zoom_to(1)
    game.choose("assign")
    for i in 6000:
        game.sim.step()
        if game.sim.arriving:
            break
    game.sync_models()
    game.update_hud()
    await process_frame
    await click(hud.tag.get_global_rect().get_center())
    await click(hud.buttons.land27.get_global_rect().get_center())
    check(game.sim.landing_dir == -1 and game.sim.direction == 1,"switch arrival only to 27")
    await click(hud.buttons.land09.get_global_rect().get_center())
    check(game.sim.landing_dir == 1 and game.sim.direction == 1,"switch arrival back to 09")
    for i in 8000:
        game.sim.step()
        if game.sim.route == null:
            break
    game.sync_models()
    game.update_hud()
    await process_frame
    var prior: int = game.sim.events.redirect
    await drag_to(hud.status.get_global_rect().get_center(),Vector2(100,95),125)
    game.sim.command("land27")
    check(game.sim.events.redirect == prior and not game.sim.can_vector() and game.sim.landing_dir == 1,"late drag and runway change ignored")
    game.reset(1)
    check(game.sim.route == null and not hud.dragging,"retry resets steering")
    game.choose("assign")
    for i in 6000:
        game.sim.step()
        if game.sim.arriving:
            break
    game.sim.fuel_percent = 25.1
    game.sim.redirect(Vector2(-260,20))
    game.choose("time")
    game._process(0.1)
    check(hud.fuel.visible and hud.fuel.text.contains("LOW FUEL") and is_equal_approx(game.sim.fuel_percent,24.6),"4x fuel burn and warning")
    game.sim.fuel_percent = 0.1
    game._process(0.1)
    var final_target: Vector2 = game.sim.route.waypoint
    game.sim.redirect(Vector2(0,30))
    game.choose("land27")
    check(game.sim.fuel_percent == 0 and game.sim.route.waypoint == final_target and game.sim.landing_dir == 1,"fuel exhaustion preserves last route")
    game.choose("retry")
    game.update_hud()
    check(not hud.fuel.visible and game.sim.fuel_percent == 100,"retry restores fuel")
    quit(1 if failed else 0)

func drag_to(at: Vector2, offset: Vector2, delay := 0) -> void:
    var press := InputEventMouseButton.new()
    press.position = at
    press.button_index = MOUSE_BUTTON_LEFT
    press.pressed = true
    root.push_input(press,true)
    for i in delay:
        game.sim.step()
    var motion := InputEventMouseMotion.new()
    motion.position = at + offset
    motion.button_mask = MOUSE_BUTTON_MASK_LEFT
    root.push_input(motion,true)
    game.update_hud()
    if delay == 0:
        check(game.hud.preview.visible,"live drag arrow")
    var release := InputEventMouseButton.new()
    release.button_index = MOUSE_BUTTON_LEFT
    release.position = motion.position
    release.pressed = false
    root.push_input(release,true)
    await process_frame
