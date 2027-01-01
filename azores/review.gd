extends RefCounted

const Traffic = preload("res://azores/traffic.gd")
var low := Vector3(INF,INF,INF)
var high := -low
var hull: PackedVector2Array

func measure(model: Node3D) -> PackedVector2Array:
    var points := PackedVector2Array()
    for mesh in model.find_children("*", "MeshInstance3D", true, false):
        var local: Transform3D = model.global_transform.affine_inverse() * mesh.global_transform
        for s in mesh.mesh.get_surface_count():
            var vertices: PackedVector3Array = mesh.mesh.surface_get_arrays(s)[Mesh.ARRAY_VERTEX]
            for v in vertices:
                var p: Vector3 = local * v
                low = low.min(p)
                high = high.max(p)
                points.append(Vector2(p.x,p.z))
    hull = Geometry2D.convex_hull(points)
    hull.resize(hull.size()-1)
    return hull

func checks(model: Node3D, data: Dictionary) -> bool:
    print("Local XYZ bounds in m ",low," to ",high," size ",high-low)
    var ok := (high-low).distance_to(Vector3(25.034,7.48,23)) < 0.03 and absf(low.y)<0.01
    for key in ["Gear_Nose","Gear_Main_L","Gear_Main_R","Propeller_L","Propeller_R"]:
        var group := model.find_child(key,true,false) as Node3D
        if group == null:
            return false
        var p := model.to_local(group.global_position)
        print(key," ",p)
        ok = ok and group.get_child_count()>0
        if key == "Gear_Nose":
            ok = ok and absf(p.z+8.22)<0.02
    var route := Traffic.new(data,hull,0)
    # A circle centred on the turn centre sweeps each hull vertex through
    # a constant radius. Check both directions and both sides of the axis.
    var margin := INF
    for sign_x in [-1,1]:
        for v in hull:
            var to_center := v - Vector2(sign_x*route.radius, data.gear_offset)
            margin = minf(margin, data.taxi_half_width-absf(to_center.length()-route.radius))
    print("Turn radial margin (m) ",margin)
    ok = ok and margin>0
    for i in range(ceil(100*route.lineup)):
        var d := i*0.01
        if route.outbound(d).origin.distance_to(route.outbound(d+0.01).origin)>0.011:
            return false
    for order in ["assign","assign27"]:
        for mode in ["slow","normal","fast"]:
            var flight := Traffic.new(data,hull,1)
            flight.command(order)
            for i in 6000:
                flight.step()
                if flight.arriving:
                    break
            flight.command(mode)
            var side := flight.direction
            var hold_pose := flight.outbound(flight.distance)
            var factor := flight.inbound_speed
            var target := Vector2(-240*side,60)
            flight.redirect(target)
            for i in 30:
                flight.step()
            var before := flight.inbound()
            flight.redirect(Vector2(-190*side,40))
            ok = ok and flight.inbound().is_equal_approx(before)
            flight.command("land27" if side == 1 else "land09")
            ok = ok and flight.inbound().is_equal_approx(before) and flight.landing_dir == -side
            ok = ok and flight.outbound(flight.distance).is_equal_approx(hold_pose)
            flight.command("takeoff")
            var previous := before
            var fuel := flight.fuel_percent
            for i in 20000:
                flight.step()
                var current := flight.inbound()
                if current.origin.distance_to(previous.origin) > 0.65 or current.y.dot(previous.y) < 0.99:
                    print("Path jump ",flight.tick, previous, current)
                    return false
                if flight.events.has("touchdown") and flight.events.touchdown < flight.tick:
                    ok = ok and flight.fuel_percent == fuel
                previous = current
                fuel = flight.fuel_percent
                if not flight.result.is_empty():
                    break
            ok = ok and flight.inbound_speed == factor and flight.events.has("rejoin")
            ok = ok and flight.events.has("shutdown") and flight.inbound().is_equal_approx(flight.outbound(0))
            print("Changed runway ",order," ",mode," ",flight.result," success ",ok)
        var baseline := {}
        for test in [[0,false,"AZ 102 departed · AZ 215 parked"],[1,false,"Contact"],[1,true,"AZ 102 departed · AZ 215 parked"],[0,false,"AZ 102 departed · AZ 215 parked"]]:
            var sim := Traffic.new(data,hull,test[0])
            sim.command(order)
            var previous := sim.inbound()
            var touchdown_fuel := -1.0
            for i in 27000:
                if sim.state == Traffic.State.HOLD:
                    if not test[1]:
                        sim.command("takeoff")
                    elif sim.exited:
                        sim.command("line")
                if sim.state == Traffic.State.LINED_UP:
                    sim.command("takeoff")
                sim.step()
                if sim.events.has("touchdown"):
                    if touchdown_fuel < 0:
                        touchdown_fuel = sim.fuel_percent
                    ok = ok and sim.fuel_percent == touchdown_fuel and touchdown_fuel > 0
                if sim.exited:
                    var current := sim.inbound()
                    ok = ok and current.origin.distance_to(previous.origin) < (data.taxi_speed + 0.1)*Traffic.DT
                    ok = ok and current.origin.distance_to(sim.tug_pose().origin) > 17
                previous = sim.inbound()
                if sim.result != "":
                    break
            print(order," ",test," -> ",sim.result," ",sim.events)
            ok = ok and test[2] == sim.result
            if test[2] != "Contact":
                ok = ok and sim.events.has("shutdown") and sim.events.exit < sim.events.parked and sim.events.parked < sim.events.shutdown
                ok = ok and sim.inbound().is_equal_approx(sim.outbound(0))
                ok = ok and sim.inbound_roll == 0
            if test[0] == 0 and sim.events.has("shutdown"):
                var times := sim.events
                var total: float = times.shutdown * Traffic.DT
                print("1x seconds ", order, " tow ", times.taxi*Traffic.DT,
                    " taxi ", (times.hold-times.taxi)*Traffic.DT,
                    " departure ", (times.departed-times.takeoff)*Traffic.DT,
                    " return ", (times.shutdown-times.exit)*Traffic.DT, " total ", total)
                ok = ok and times.touchdown - times.hold == roundi(data.approach_seconds[0]/Traffic.DT)
                ok = ok and total >= 110 and total <= 145
                if baseline.is_empty():
                    baseline = sim.events.duplicate()
                else:
                    print("Replay event ticks match: ", baseline == sim.events)
                    ok = ok and baseline == sim.events
    var control := Traffic.new(data,hull,0)
    control.command("assign")
    for i in 12000:
        control.step()
        if control.arriving:
            break
    control.command("slow")
    for i in 2400:
        control.step()
        if control.inbound_x >= data.commit_x:
            break
    control.command("fast")
    return ok and control.inbound_speed == 0.7 and control.inbound_x >= data.commit_x
