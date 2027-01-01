extends RefCounted
# World plan coordinates in metres. A leg joins two turns by a straight
# tangent. The first leg can finish at a waypoint with any heading.
var points := PackedVector2Array()
var next := 1
var position: Vector2
var heading: Vector2
var remaining := 0.0
var length := 0.0
var waypoint := Vector2.INF
var return_length := 0.0
var start_height: float

func _init(start: Vector2, nose: Vector2, altitude: float) -> void:
    position = start
    heading = nose
    start_height = altitude
    points.append(start)

func append_point(p: Vector2) -> void:
    var gap := points[-1].distance_to(p)
    if gap > 0.0001:
        points.append(p)
        length += gap

func arc(center: Vector2, offset: Vector2, angle: float) -> void:
    var steps := ceili(absf(angle)*48.0)
    for i in range(1,steps+1):
        append_point(center+offset.rotated(angle*i/steps))

func sweep(a: float, sign_turn: float) -> float:
    if absf(wrapf(a,-PI,PI)) < 0.00001:
        return 0.0
    return sign_turn*fposmod(a*sign_turn,TAU)

func leg(goal: Vector2, nose: Vector2, end_nose: Vector2, radius: float) -> Vector2:
    var start := points[-1]
    var free_end := end_nose == Vector2.ZERO
    if free_end:
        waypoint = goal
        # A short drag needs a tighter turn to reach the point directly.
        radius = minf(radius, maxf(1.0,start.distance_to(goal)*0.42))
    var shortest := INF
    var best := PackedVector2Array()
    var result := nose
    for a in [-1.0,1.0]:
        for b in ([0.0] if free_end else [-1.0,1.0]):
            var c1 := start + nose.rotated(PI/2)*radius*float(a)
            var c2 := goal + end_nose.rotated(PI/2)*radius*float(b)
            var delta := c2-c1
            var diff := radius*(float(b)-float(a))
            if delta.length() < absf(diff):
                continue
            var tangent := delta.angle()-asin(clampf(diff/maxf(delta.length(),0.0001),-1,1))
            var turn1 := sweep(tangent-nose.angle(),a)
            var turn2 := 0.0 if free_end else sweep(end_nose.angle()-tangent,b)
            var cost := (absf(turn1)+absf(turn2))*radius + sqrt(maxf(0,delta.length_squared()-diff*diff))
            if cost >= shortest:
                continue
            shortest = cost
            result = Vector2.from_angle(tangent)
            var join := c2-result.rotated(PI/2)*radius*float(b)
            best = PackedVector2Array([c1,c2,join,Vector2(turn1,turn2)])
    arc(best[0],start-best[0],best[3].x)
    append_point(best[2])
    arc(best[1],best[2]-best[1],best[3].y)
    append_point(goal)
    remaining = length
    return result

func advance(distance: float) -> bool:
    while next < points.size():
        var delta := points[next]-position
        var gap := delta.length()
        heading = delta.normalized()
        if distance < gap:
            position += heading*distance
            remaining -= distance
            return false
        distance -= gap
        remaining -= gap
        position = points[next]
        next += 1
    return true
