extends CanvasLayer

signal order(cmd: String)
signal pick(aircraft: Node3D)

const Traffic = preload("res://azores/traffic.gd")
const STATES := ["Ready at stand","Taxiing","Holding short","Entering runway","Lined up","Departing","Climbing","Pushback","Disconnecting","Tug clearing"]
const MINT := Color("#79e5c2")
const AMBER := Color("#ffd47e")
const INK := Color("#112731")
const EDGE := 20.0

var controls := PanelContainer.new()
var runway_badge := PanelContainer.new()
var runway_name := Label.new()
var other_badge := PanelContainer.new()
var card := PanelContainer.new()
var rows := BoxContainer.new()
var tag := Button.new()
var dragging := false
var cursor := Vector2.ZERO
var drag_origin := Vector2.ZERO
var arrow := Line2D.new()
var preview := Line2D.new()
var destination := Line2D.new()

func point_arrow(line: Line2D, start: Vector2, end: Vector2) -> void:
    var back := (start-end).normalized()*19
    line.points = PackedVector2Array([start,end,end+back.rotated(0.55),end,end+back.rotated(-0.55)])
var summary := Label.new()
var fuel := Label.new()
var callsign := Label.new()
var status := Label.new()
var commands := HBoxContainer.new()
var buttons := {}
var marker := Line2D.new()
var stem := Line2D.new()
var inbound: Node3D

func _box(color: Color, margin: int) -> StyleBoxFlat:
    var box := StyleBoxFlat.new()
    box.bg_color = color
    box.set_corner_radius_all(12)
    box.set_content_margin_all(margin)
    box.content_margin_left += 8
    box.content_margin_right += 8
    return box

func _panel(panel: PanelContainer) -> void:
    var box := _box(Color("#10232df9"), 12)
    box.shadow_color = Color(0,0,0,0.25)
    box.shadow_size = 8
    panel.add_theme_stylebox_override("panel", box)
    add_child(panel)

func _label(line: HBoxContainer, label: Label, color: Color) -> void:
    label.add_theme_font_size_override("font_size", 28)
    label.add_theme_color_override("font_color",color)
    line.add_child(label)

func _style(button: Button, accent: Color) -> void:
    button.focus_mode = Control.FOCUS_NONE
    button.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
    button.add_theme_font_size_override("font_size",28)
    button.custom_minimum_size.y = 58
    button.add_theme_stylebox_override("normal",_box(accent,8))
    button.add_theme_stylebox_override("hover",_box(accent.lightened(0.16),8))
    button.add_theme_stylebox_override("pressed",_box(accent.darkened(0.15),8))
    button.add_theme_stylebox_override("disabled",_box(AMBER,8))
    button.add_theme_color_override("font_disabled_color",INK)
    for key in ["font_color","font_hover_color","font_pressed_color"]:
        button.add_theme_color_override(key, INK if accent == MINT or accent == AMBER else Color.WHITE)

func _button(line: HBoxContainer, key: String, title: String, accent := Color("#28434f")) -> void:
    var button := Button.new()
    button.text = title
    _style(button,accent)
    button.pressed.connect(order.emit.bind(key))
    line.add_child(button)
    buttons[key] = button

func _ready() -> void:
    _panel(runway_badge)
    runway_badge.mouse_filter = Control.MOUSE_FILTER_IGNORE
    runway_badge.add_child(runway_name)
    runway_name.text = "RWY 09  →"
    runway_name.add_theme_font_size_override("font_size",32)
    runway_name.add_theme_color_override("font_color",MINT)
    _panel(other_badge)
    other_badge.mouse_filter = Control.MOUSE_FILTER_IGNORE
    var other_name := Label.new()
    other_name.text = "←  RWY 27"
    other_name.add_theme_font_size_override("font_size",32)
    other_name.add_theme_color_override("font_color",MINT)
    other_badge.add_child(other_name)
    for line in [arrow,preview,destination]:
        line.width = 5
        line.antialiased = true
        line.default_color = AMBER if line == arrow else MINT
        add_child(line)
    for i in 33:
        destination.add_point(Vector2.from_angle(i*TAU/32)*14)
    add_child(marker)
    add_child(stem)
    marker.width = 4
    stem.width = 3
    marker.antialiased = true
    stem.antialiased = true
    _panel(controls)
    var global := HBoxContainer.new()
    global.add_theme_constant_override("separation",12)
    controls.add_child(global)
    _label(global,summary,MINT)
    _label(global,fuel,MINT)
    fuel.custom_minimum_size.x = 230
    fuel.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    _button(global,"zoom","2× view")
    _button(global,"time","4× time")
    _button(global,"scenario","Restart")
    buttons.scenario.tooltip_text = "Restart with a different arrival. Timing starts when AZ 102 stops at the hold and assumes normal approach speed."
    _button(global,"retry","Retry")
    _style(tag,AMBER)
    tag.text = "AZ 215   ·   Inbound"
    tag.pressed.connect(func(): pick.emit(inbound))
    add_child(tag)
    _panel(card)
    rows.vertical = true
    card.add_child(rows)
    rows.add_theme_constant_override("separation",9)
    var header := HBoxContainer.new()
    header.add_theme_constant_override("separation",22)
    rows.add_child(header)
    _label(header,callsign,MINT)
    _label(header,status,Color.WHITE)
    rows.add_child(commands)
    commands.add_theme_constant_override("separation",10)
    _button(commands,"assign","RWY 09 →",MINT)
    _button(commands,"assign27","← RWY 27",MINT)
    _button(commands,"line","Line Up")
    _button(commands,"takeoff","Takeoff",MINT)
    for mode in ["slow","normal","fast"]:
        _button(commands,mode,mode.capitalize())
    _button(commands,"land09","09 →")
    _button(commands,"land27","← 27")
    card.hide()
    tag.hide()

func refresh(sim: Traffic, camera: Camera3D, selected: Node3D, arrival: Node3D, level: int, rate: int) -> void:
    inbound = arrival
    var screen := get_viewport().get_visible_rect()
    var landing := selected == arrival
    var active := sim.result.is_empty()
    var side_x := sim.landing_dir if landing else sim.direction
    var threshold := Vector3(side_x*(40.0-sim.config.runway_end),0,sim.config.runway_z-sim.config.runway_width/2.0)
    runway_name.text = "RWY 09  →" if side_x == 1 else "←  RWY 27"
    var anchor := camera.unproject_position(threshold)
    runway_badge.reset_size()
    runway_badge.position = (anchor-Vector2(runway_badge.size.x/2,runway_badge.size.y+22)).round()
    runway_badge.visible = screen.encloses(runway_badge.get_rect())
    other_badge.reset_size()
    threshold.x = -threshold.x
    other_badge.position = (camera.unproject_position(threshold)-Vector2(other_badge.size.x/2,other_badge.size.y+22)).round()
    other_badge.visible = sim.state == Traffic.State.READY and screen.encloses(other_badge.get_rect())
    var arrival_status := "Rolling out"
    if sim.events.has("shutdown"):
        arrival_status = "Parked · Engines off"
    elif sim.events.has("parked"):
        arrival_status = "Shutting down"
    elif sim.exited:
        arrival_status = "Taxiing to stand"
    summary.text = "Touchdown %d s after hold" % sim.config.approach_seconds[sim.scenario]
    fuel.visible = sim.arriving and not sim.events.has("touchdown") and active
    if fuel.visible:
        var low := sim.events.has("low_fuel")
        var prefix := "LOW FUEL" if low else "Fuel"
        fuel.text = "%s  %d%%" % [prefix, ceili(sim.fuel_percent)]
        if sim.fuel_percent == 0:
            fuel.text = "Fuel empty"
        fuel.add_theme_color_override("font_color",Color("#ff997d") if low else MINT)
    if sim.arriving:
        summary.text = "AZ 215   ·   Touchdown in %.1f s" % sim.seconds_to_touchdown()
        if sim.route != null:
            var phase := "To target" if sim.route.remaining > sim.route.return_length else "Rejoining"
            summary.text = "AZ 215  ·  %s  ·  RWY %s  ·  %.1f s to touchdown" % [phase, "09" if sim.landing_dir == 1 else "27", sim.seconds_to_touchdown()]
        if sim.can_vector() and dragging:
            summary.text = "Release to redirect AZ 215"
        if sim.events.has("touchdown"):
            summary.text = "AZ 215   ·   " + arrival_status
    if selected == null and not sim.arriving:
        summary.text = "Select aircraft    /    " + summary.text
    if not active:
        summary.text = "%s    ·    %.1f s" % [sim.result,sim.tick*Traffic.DT]
    buttons.zoom.text = "%d× view" % (3-level)
    buttons.time.text = "%d× time" % (5-rate)
    buttons.scenario.text = "Restart with %d s arrival" % sim.config.approach_seconds[1-sim.scenario]
    controls.reset_size()
    controls.position = Vector2(28,screen.end.y-controls.size.y-28)
    var point := camera.unproject_position(arrival.global_position)
    var nose := -sim.inbound().y
    var compass := ["→","↘","↓","↙","←","↖","↑","↗"]
    var bearing: String = compass[posmod(roundi(nose.angle()/(PI/4)),8)]
    arrow.visible = active and arrival.visible and not sim.events.has("touchdown") and screen.has_point(point)
    if arrow.visible:
        var start := point+nose*(54*level)
        point_arrow(arrow,start,start+nose*76)
    preview.visible = dragging and sim.can_vector() and cursor.distance_to(drag_origin) >= 20
    if preview.visible:
        point_arrow(preview,point if screen.has_point(point) else drag_origin,cursor)
    destination.visible = active and sim.route != null and sim.route.remaining > sim.route.return_length
    if destination.visible:
        var goal := sim.route.waypoint
        destination.position = camera.unproject_position(Vector3(goal.x,0,goal.y))
    # A flight can be actionable before it reaches the visible approach.
    tag.visible = active and arrival.visible and not landing and not sim.exited and not screen.has_point(point)
    if tag.visible:
        tag.text = "AZ 215   ·   Inbound"
        if sim.can_vector():
            tag.text = "AZ 215  %s   ·   Drag to steer" % bearing
        tag.reset_size()
        tag.position = (point-tag.size/2-Vector2(0,76*level)).clamp(Vector2.ONE*EDGE, screen.end-tag.size-Vector2(EDGE,140))
        if runway_badge.visible and runway_badge.get_rect().grow(12).intersects(tag.get_rect()):
            tag.position.y = maxf(EDGE,runway_badge.position.y-tag.size.y-14)
    card.visible = active and selected != null and selected.visible
    marker.hide()
    stem.hide()
    if not card.visible:
        return
    point = camera.unproject_position(selected.global_position)
    var on_screen := screen.has_point(point)
    if not on_screen and not landing:
        card.hide()
        return
    var accent := AMBER if landing else MINT
    callsign.text = "AZ 215" if landing else "AZ 102"
    callsign.add_theme_color_override("font_color",accent)
    status.text = STATES[sim.state]
    if sim.state == Traffic.State.READY:
        status.text = "Assign runway"
    if landing:
        if sim.events.has("touchdown"):
            status.text = arrival_status
        else:
            status.text = "Final  ·  %d m" % (sim.config.touchdown_x - sim.inbound_x)
            if sim.can_vector():
                status.text = "%s   RWY %s   ·   Drag to steer" % [bearing, "09" if sim.landing_dir == 1 else "27"]
    buttons.assign.visible = not landing and sim.state == Traffic.State.READY
    buttons.assign27.visible = buttons.assign.visible
    buttons.line.visible = not landing and sim.state == Traffic.State.HOLD
    buttons.takeoff.visible = not landing and sim.state in [Traffic.State.HOLD,Traffic.State.LINED_UP]
    var can_adjust: bool = landing and sim.can_vector()
    buttons.land09.visible = can_adjust
    buttons.land27.visible = can_adjust
    buttons.land09.disabled = sim.landing_dir == 1
    buttons.land27.disabled = sim.landing_dir == -1
    for cmd in ["slow","normal","fast"]:
        buttons[cmd].visible = can_adjust
        buttons[cmd].disabled = is_equal_approx(sim.inbound_speed,{"slow":0.7,"normal":1.0,"fast":1.3}[cmd])
    commands.visible = buttons.assign.visible or buttons.takeoff.visible or can_adjust
    # Keep the approach path just above the hold clear at airport zoom.
    rows.vertical = landing or level != 1 or sim.state != Traffic.State.HOLD
    rows.add_theme_constant_override("separation",9 if rows.vertical else 22)
    card.reset_size()
    var radius := 46.0*level
    var above := point.y - radius - 17 - card.size.y
    var side := -1 if above >= EDGE and not (landing and nose.y < -0.45 and point.y < screen.end.y-400) else 1
    var y := above if side == -1 else point.y + radius + 17
    card.position = Vector2(point.x-card.size.x/2,y).clamp(Vector2.ONE*EDGE,screen.end-card.size-Vector2(EDGE,130)).round()
    if card.get_rect().intersects(runway_badge.get_rect()):
        runway_badge.hide()
    if card.get_rect().intersects(other_badge.get_rect()):
        other_badge.hide()
    if tag.visible and card.get_rect().grow(10).intersects(tag.get_rect()):
        tag.position.y = maxf(EDGE,card.position.y-tag.size.y-14)
    if not on_screen:
        return
    marker.visible = true
    marker.default_color = accent
    marker.position = point
    if marker.get_meta("radius",0.0) != radius:
        marker.clear_points()
        for i in 65:
            marker.add_point(Vector2.from_angle(TAU*i/64)*radius)
        marker.set_meta("radius",radius)
    stem.visible = true
    stem.default_color = accent
    var edge_y := card.position.y + (card.size.y if side == -1 else 0.0)
    stem.points = PackedVector2Array([point+Vector2(0,side*radius),Vector2(clampf(point.x,card.position.x+10,card.position.x+card.size.x-10),edge_y)])
