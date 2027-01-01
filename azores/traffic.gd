extends RefCounted
# Plan coordinates are metres (east, south). The path tracks the main axle.
enum State { READY, TAXI, HOLD, ENTERING, LINED_UP, ROLL, CLEAR, PUSH, RELEASE, TUG_AWAY }
const DT := 1.0 / 60.0
var config: Dictionary
var turns: Array[Vector2] = []
var radius: float
var arc: float
var first: float
var straight: float
var hold: float
var lineup: float
var distance := 0.0
var tug_distance := 0.0
var push_end: float
const TUG_TURN := 10.0
const TUG_STRAIGHT := 32.0
const TUG_PARK := TUG_STRAIGHT + TUG_TURN*PI/2 + 22.0
var state := State.READY
var direct := false
var speed := 0.0
var inbound_speed := 1.0
var scenario := 0
var arriving := false
var exited := false
var inbound_x: float
const Approach = preload("res://azores/approach.gd")
var route: Approach
var landing_dir := 1
var fuel_percent := 100.0

# AC02 trial reserve. One simulation second costs the same at 1x and 4x.
func burn_fuel() -> void:
    var mode := "normal"
    if inbound_x < config.commit_x:
        if inbound_speed < 1.0:
            mode = "slow"
        elif inbound_speed > 1.0:
            mode = "fast"
    fuel_percent = maxf(0.0, fuel_percent - config.fuel_percent_per_second[mode]*DT)
    if fuel_percent <= config.fuel_warning_percent and not events.has("low_fuel"):
        events.low_fuel = tick
    if fuel_percent <= 0.000001 and not events.has("empty"):
        fuel_percent = 0.0
        events.empty = tick

func can_vector() -> bool:
    return arriving and result.is_empty() and inbound_x < config.commit_x and fuel_percent > 0

func redirect(target: Vector2, runway: int = 0) -> void:
    if not can_vector():
        return
    var current := inbound()
    var nose := -current.y
    var start := current.origin - nose*float(config.gear_offset)
    var path := Approach.new(start,nose,height_in())
    if runway != 0:
        configure_landing(runway)
    if target.is_finite():
        nose = path.leg(target,nose,Vector2.ZERO,config.air_turn_radius)
    var via_length := path.length
    inbound_x = config.join_x
    path.leg(Vector2(inbound_x*landing_dir,config.runway_z),nose,Vector2.RIGHT*landing_dir,config.air_turn_radius)
    path.return_length = path.length-via_length
    route = path
    events.redirect = tick
    events.erase("rejoin")

var inbound_exit := 0.0
var inbound_roll := 0.0
var tick := 0
var result := ""
var events := {}
var separation := INF
var footprint := PackedVector2Array()
# Route coordinates increase along the takeoff roll. Reflect the path and
# heading at the world boundary for 27, keeping the model right-handed.
var direction := 1
var exit_length: float
var stand_turn: float
var park_distance: float
const SHUTDOWN_SECONDS := 3.0
var outbound_phase := 0.0
var inbound_phase := 0.0

func _init(data: Dictionary, shape: PackedVector2Array, schedule: int) -> void:
    config = data
    footprint = shape
    scenario = schedule
    for t in data.turns:
        turns.append(Vector2(t[0], t[1]))
    radius = data.radius
    arc = radius * PI / 2
    exit_length = 2*arc + turns[1].y - turns[2].y + data.exit_taxi_distance
    configure_route(1)
    inbound_x = data.touchdown_x - data.approach_speed * data.approach_seconds[scenario]

func configure_route(sign_x: int) -> void:
    direction = sign_x
    var data := config
    # Push back from the same physical stand toward the opposite end.
    turns[0].x = direction * data.stand[0] + radius
    first = data.stand[1] - data.gear_offset - turns[0].y
    push_end = first + arc
    configure_landing(sign_x)
    straight = turns[0].x - turns[1].x
    hold = first + 2 * arc + straight + turns[1].y - data.hold_main_gear_z
    lineup = hold + data.hold_main_gear_z - turns[2].y + arc

func configure_landing(sign_x: int) -> void:
    landing_dir = sign_x
    stand_turn = exit_length - config.exit_taxi_distance + turns[3].x - (landing_dir*config.stand[0]+radius)
    park_distance = stand_turn + push_end

func pose(axle: Vector2, heading: float, side: int = 0) -> Transform2D:
    if side == 0:
        side = direction
    axle.x *= side
    var t := Transform2D(heading * side, axle)
    t.origin -= t.y * float(config.gear_offset)
    return t

func stand_pose(d: float, side: int) -> Transform2D:
    var x: float = side*config.stand[0]
    if d < first:
        return pose(Vector2(x,config.stand[1]-config.gear_offset-d),PI,side)
    var angle := (d-first)/radius
    return pose(Vector2(x+radius,turns[0].y)+Vector2.LEFT.rotated(angle)*radius,angle-PI,side)

func outbound(d: float) -> Transform2D:
    if d < push_end:
        return stand_pose(d,direction)
    d -= push_end
    if d < straight:
        return pose(Vector2(turns[0].x - d, 0), -PI/2)
    d -= straight
    if d < arc:
        return pose(turns[1] + Vector2.DOWN.rotated(d/radius)*radius, d/radius - PI/2)
    d -= arc
    if d < turns[1].y - turns[2].y:
        return pose(turns[1] + Vector2(-radius, -d), 0)
    d -= turns[1].y - turns[2].y
    if d < arc:
        return pose(turns[2] + Vector2.LEFT.rotated(d/radius)*radius, d/radius)
    return pose(Vector2(turns[2].x + d - arc, config.runway_z), PI/2)

func tug_pose() -> Transform2D:
    var aircraft := outbound(minf(distance,push_end))
    var tow: float = config.nose_offset + config.tow_length + config.tug_half_length
    var origin := aircraft * Vector2(0,-tow)
    if tug_distance <= TUG_STRAIGHT:
        return Transform2D(aircraft.get_rotation(),origin + Vector2.LEFT*tug_distance*direction)
    var travelled := tug_distance - TUG_STRAIGHT
    var theta := minf(travelled/TUG_TURN,PI/2)
    var center := origin + Vector2(-TUG_STRAIGHT*direction,TUG_TURN)
    var pos := center + Vector2.UP.rotated(-theta*direction)*TUG_TURN
    pos.y += maxf(0, travelled-TUG_TURN*PI/2)
    return Transform2D((-PI/2-theta)*direction,pos)

func inbound() -> Transform2D:
    if route != null:
        return pose(route.position,route.heading.angle()+PI/2,1)
    # Taxi the last part of the route nose-first along the pushback curve.
    if inbound_exit >= stand_turn:
        return stand_pose(park_distance - inbound_exit,landing_dir)
    if inbound_exit <= 0:
        return pose(Vector2(inbound_x, config.runway_z), PI/2,landing_dir)
    if inbound_exit < arc:
        var a := inbound_exit / radius
        return pose(turns[3] + Vector2.UP.rotated(a)*radius, PI/2+a,landing_dir)
    var d := inbound_exit - arc
    var leg := turns[1].y-turns[2].y
    if d < leg:
        return pose(turns[3] + Vector2(radius,d),PI,landing_dir)
    d -= leg
    var corner := Vector2(turns[3].x, turns[1].y)
    if d < arc:
        return pose(corner+Vector2.RIGHT.rotated(d/radius)*radius,PI+d/radius,landing_dir)
    return pose(Vector2(corner.x-(d-arc),0),-PI/2,landing_dir)

func height_out() -> float:
    return maxf(0.0, (speed - float(config.lift_speed)) * 1.45)

func height_in() -> float:
    var altitude := maxf(0.0, (float(config.touchdown_x)-inbound_x) * 0.12)
    if route != null:
        return lerpf(altitude,route.start_height,route.remaining/maxf(route.length,0.001))
    return altitude

func command(order: String) -> void:
    if result != "":
        return
    if order in ["assign","assign27"] and state == State.READY:
        configure_route(-1 if order == "assign27" else 1)
        state = State.PUSH
    elif state == State.HOLD and order in ["line", "takeoff"]:
        direct = order == "takeoff"
        state = State.ENTERING
    elif order == "takeoff" and state == State.LINED_UP:
        state = State.ROLL
    elif can_vector() and order in ["land09","land27"]:
        var side := 1 if order == "land09" else -1
        if side != landing_dir:
            redirect(Vector2.INF,side)
    elif can_vector() and order in ["slow","normal","fast"]:
        inbound_speed = {"slow":0.7,"normal":1.0,"fast":1.3}[order]
    else:
        return
    events[order] = tick

func seconds_to_touchdown() -> float:
    var normal_leg: float = config.touchdown_x - maxf(inbound_x, config.commit_x)
    var adjustable_leg: float = maxf(0.0, config.commit_x-inbound_x)
    if route != null:
        adjustable_leg += route.remaining
    return maxf(0.0,normal_leg + adjustable_leg/inbound_speed) / config.approach_speed

func advance_inbound() -> void:
    if route != null:
        if route.advance(config.approach_speed*inbound_speed*DT):
            route = null
            events.rejoin = tick
        return
    if inbound_x < config.touchdown_x:
        var factor := inbound_speed if inbound_x < config.commit_x else 1.0
        inbound_x = minf(config.touchdown_x, inbound_x + config.approach_speed*factor*DT)
        if inbound_x == config.touchdown_x:
            events.touchdown = tick
            inbound_roll = config.approach_speed
    elif inbound_x < turns[3].x:
        var target := minf(config.approach_speed, sqrt(config.turn_speed**2 + 4.0*(turns[3].x-inbound_x)))
        inbound_roll = move_toward(inbound_roll, target, DT*4)
        inbound_x = minf(turns[3].x, inbound_x + inbound_roll*DT)
    else:
        var remaining := park_distance - inbound_exit
        var accel: float = config.taxi_acceleration
        var target: float = config.turn_speed
        if inbound_exit >= exit_length and inbound_exit < stand_turn:
            var approach := stand_turn - inbound_exit
            target = minf(config.taxi_speed, sqrt(config.turn_speed**2 + 2*accel*approach))
        # Ease down to walking pace before the final straight.
        var to_apron := maxf(0, remaining - first)
        target = minf(target, sqrt(config.parking_speed**2 + 2*accel*to_apron))
        target = minf(target, sqrt(2*accel*remaining))
        inbound_roll = move_toward(inbound_roll, target, accel*DT)
        inbound_exit = minf(park_distance,inbound_exit + inbound_roll * DT)
        if not exited and inbound_exit >= exit_length:
            exited = true
            events.exit = tick
        if inbound_exit >= park_distance:
            inbound_roll = 0
            events.parked = tick

func taxi_target(d: float) -> float:
    # Brake before the bend leading to the hold.
    var start := push_end + straight
    if d > start + arc:
        return config.taxi_speed
    var approach := maxf(0,start-d)
    return minf(config.taxi_speed,sqrt(config.turn_speed**2 + 2*config.taxi_acceleration*approach))

func step() -> void:
    if result != "":
        return
    tick += 1
    if arriving and not events.has("parked"):
        if not events.has("touchdown") and fuel_percent > 0:
            burn_fuel()
        advance_inbound()
    # Compress the tow and departure independently. Keep the approach clock,
    # braking on rollout and propeller animation on the fixed simulation tick.
    var motion_dt := DT
    if state == State.TUG_AWAY:
        motion_dt *= config.tug_clearance_pace
    elif state in [State.PUSH, State.RELEASE]:
        motion_dt *= config.tow_pace
    elif state in [State.ENTERING, State.ROLL, State.CLEAR]:
        motion_dt *= config.departure_pace
    if state == State.PUSH:
        speed = move_toward(speed, minf(config.push_speed,sqrt(2.0*(push_end-distance))),motion_dt)
        distance = minf(push_end,distance + speed*motion_dt)
        if distance == push_end:
            speed = 0
            state = State.RELEASE
            events.push_stop = tick
    elif state == State.RELEASE:
        if tick - events.push_stop >= config.release_seconds/motion_dt:
            state = State.TUG_AWAY
            events.disconnect = tick
    elif state == State.TUG_AWAY:
        speed = move_toward(speed,minf(4.0,sqrt(4.0*(TUG_PARK-tug_distance))),2.0*motion_dt)
        tug_distance = minf(TUG_PARK,tug_distance+speed*motion_dt)
        if tug_distance == TUG_PARK:
            speed = 0
            state = State.TAXI
            events.taxi = tick
    elif state in [State.TAXI,State.ENTERING]:
        var stop := hold if state == State.TAXI else lineup
        var brake := not (state == State.ENTERING and direct)
        var target: float = taxi_target(distance) if state == State.TAXI else config.entry_speed
        var acceleration: float = config.taxi_acceleration if state == State.TAXI else 2.5
        if brake:
            target = minf(target,sqrt(2*acceleration*(stop-distance)))
        speed = move_toward(speed,target,acceleration*motion_dt)
        distance = minf(stop, distance + speed*motion_dt)
        if distance == stop:
            if brake:
                speed = 0
            if state == State.TAXI:
                state = State.HOLD
                arriving = true
                events.hold = tick
            else:
                state = State.ROLL if direct else State.LINED_UP
                events.aligned = tick
    elif state == State.ROLL:
        speed += config.acceleration * motion_dt
        distance += speed*motion_dt
        if height_out() > 0 and not events.has("liftoff"):
            events.liftoff = tick
        if direction * outbound(distance).origin.x - 11.5 > config.runway_end:
            state = State.CLEAR
            events.runway_clear = tick
    elif state == State.CLEAR and not events.has("departed"):
        # Keep climbing past the furthest edge reachable by the manual camera.
        speed += config.acceleration * motion_dt
        distance += speed*motion_dt
        if direction * outbound(distance).origin.x > config.departure_exit_x:
            events.departed = tick
    if arriving and state != State.CLEAR:
        var a := outbound(distance)
        var b := inbound()
        var gap := a.origin.distance_to(b.origin)
        separation = minf(separation,gap)
        if gap < 36 and absf(height_out()-height_in()) < 7.48:
            if not Geometry2D.intersect_polygons(a*footprint,b*footprint).is_empty():
                result = "Contact"
                events.contact = tick

    # Visual rates kept below six-blade strobing at normal playback.
    if events.has("taxi") and not events.has("departed"):
        var spin_up := smoothstep(0.0,3.0,(tick-int(events.taxi))*DT)
        var frequency := 0.81 + 0.44*minf(speed/config.taxi_speed,1.0)
        if state in [State.ROLL,State.CLEAR]:
            frequency += 0.67*minf(speed/config.lift_speed,1.0)
        outbound_phase = fmod(outbound_phase + TAU*frequency*spin_up*DT,TAU)
    if arriving and not events.has("shutdown"):
        var frequency: float = 1.71 if not events.has("touchdown") else 0.81 + 0.9*inbound_roll/config.approach_speed
        if events.has("parked"):
            var elapsed := (tick-int(events.parked))*DT
            frequency *= 1.0 - smoothstep(0.0, SHUTDOWN_SECONDS, elapsed)
            if elapsed >= SHUTDOWN_SECONDS:
                events.shutdown = tick
        inbound_phase = fmod(inbound_phase + TAU*frequency*DT,TAU)
    if events.has("shutdown") and events.has("departed"):
        result = "AZ 102 departed · AZ 215 parked"
