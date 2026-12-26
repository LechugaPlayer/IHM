extends Node3D

enum Mode { ROAM, APPROACH, PASS, FLEE, LAND, REST, STUN }
var mode := Mode.ROAM
var timer := 0.0
var goal := Vector3.ZERO
var velocity := Vector3.ZERO
var phase := randf()*TAU
var pitch := 1.0
var wing_trim_db := 0.0
var wing_offset := 0.0
var model := preload("res://assets/mosquitoes/Mosquito.glb").instantiate()
var left: Node3D
var right_wing: Node3D
var voice := AudioStreamPlayer3D.new()
var side := 1.0
enum Move { DRIFT, HOVER, DART, ZIGZAG, CIRCLE, GLIDE, DIVE, ASCEND }
const LOW := Vector3(-5.65,0.14,-3.55)
const HIGH := Vector3(5.72,3.27,4.2)
var maneuver := Move.DRIFT
var commitment := 0.0
var heading := Vector3.ZERO
var acceleration := Vector3.ZERO
var flap_phase := 0.0
var free_flight := false
var aggression := randf()
var boldness := randf()
var persistence := randf()
var rest_preference := randf()
var altitude := randf()
var fear := 0.0
var fatigue := 0.0
var reaction := 0.0
var threat := Vector3.ZERO
var trigger := ""
var hesitation := 0.0

func setup(sample: AudioStreamWAV, delay: float) -> void:
	add_child(model)
	model.scale = Vector3.ONE*0.19
	left = model.get_node("WingLeft")
	right_wing = model.get_node("WingRight")
	voice.stream = sample
	voice.attenuation_model = AudioStreamPlayer3D.ATTENUATION_DISABLED
	voice.volume_db = -80
	add_child(voice)
	roam()
	timer = delay * lerpf(1.6,0.65,aggression)

func roam() -> void:
	hesitation = 0
	mode = Mode.ROAM
	timer = randf_range(1.2,2.7) * lerpf(2.2,0.55,aggression)
	commitment = 0.0

func choose_move() -> void:
	maneuver = randi_range(Move.DRIFT,Move.ASCEND)
	heading = Vector3.FORWARD.rotated(Vector3.UP,randf()*TAU)
	if absf(position.x)>4.4:
		heading.x = -signf(position.x)*maxf(absf(heading.x),0.6)
	if absf(position.z)>2.6:
		heading.z = -signf(position.z)*maxf(absf(heading.z),0.6)
	heading = heading.normalized()
	if maneuver == Move.DIVE or maneuver == Move.ASCEND:
		if position.y < 1.35:
			maneuver = Move.ASCEND
		elif position.y > 2.25:
			maneuver = Move.DIVE
		heading = (heading*0.55 + (Vector3.UP if maneuver == Move.ASCEND else Vector3.DOWN)).normalized()
	commitment = randf_range(0.65,1.05)
	match maneuver:
		Move.HOVER: commitment = randf_range(0.42,0.68)
		Move.DART: commitment = 0.42
		Move.CIRCLE: commitment = 1.45
		Move.ZIGZAG: commitment = 1.0
	commitment = minf(commitment,timer)
	goal = (position+heading*1.8).clamp(LOW,HIGH)
	if maneuver == Move.HOVER:
		goal = position

func take_off() -> void:
	velocity = Vector3.LEFT*2.6 if position.x > 5.6 else Vector3.FORWARD*2.6
	rotation = Vector3.ZERO

func alert(source: Vector3, cause: String) -> void:
	if reaction > 0 or mode == Mode.STUN or mode == Mode.FLEE:
		return
	threat = source
	trigger = cause
	reaction = 0.14+0.1*boldness+0.16*fatigue-0.06*fear
	if mode == Mode.REST:
		reaction += 0.08

func flee(eye: Vector3) -> void:
	reaction = 0
	hesitation = 0
	if mode == Mode.STUN:
		trigger = "Stun ended"
	if mode != Mode.STUN:
		fear = minf(1.0,fear+0.35)
	fatigue = minf(1.0,fatigue+0.16)
	if mode == Mode.REST:
		take_off()
	mode = Mode.FLEE
	timer = 0.35 if fatigue >= 0.75 else 0.55
	var away := (position-eye).normalized()
	goal = position + away*2.2 + Vector3(randf_range(-2,2),1,randf_range(-2,2))
	goal.y = clampf(goal.y, minf(position.y+0.8,3.2),3.2)
	goal = goal.clamp(LOW,HIGH)
	if position.distance_squared_to(goal)<0.64:
		goal = position.move_toward(Vector3(0,2,0),2.4)

func stun(direction: Vector3) -> void:
	reaction = 0
	hesitation = 0
	fear = minf(1.0,fear+0.8)
	rotation = Vector3.ZERO
	mode = Mode.STUN
	timer = randf_range(1.6,2.7)
	velocity = direction*2.6 + Vector3.DOWN
	voice.volume_db = -80

func is_buzzing() -> bool:
	return mode != Mode.STUN and mode != Mode.REST

func seek_wall() -> void:
	hesitation = 0
	mode = Mode.LAND
	timer = 6.5
	var height := clampf(lerpf(0.85,2.85,altitude)+randf_range(-0.22,0.22),0.65,3.05)
	if fatigue >= 0.75:
		# Take the shorter route to one of the two existing perches.
		if HIGH.x-position.x < HIGH.z-position.z:
			goal = Vector3(HIGH.x,height,clampf(position.z,-3,3))
		else:
			goal = Vector3(clampf(position.x,-4.6,4.6),height,HIGH.z)
	elif randf()<0.5:
		goal = Vector3(HIGH.x,height,randf_range(-3,3))
	else:
		goal = Vector3(randf_range(-4.6,4.6),height,HIGH.z)

func fly(dt: float, camera: Camera3D, quiet: bool, movement := Vector3.ZERO, still_time := 0.0, allowed := true, open_side := 0.0) -> void:
	var eye := camera.position
	var right := camera.basis.x
	timer -= dt
	phase += dt
	var old_velocity := velocity
	if reaction > 0:
		reaction -= dt
		if reaction <= 0:
			flee(threat)
	elif not free_flight and mode != Mode.PASS and mode != Mode.FLEE and mode != Mode.STUN:
		var offset := position-eye
		var distance_sq := offset.length_squared()
		var rushing := movement.dot(offset)>0 and movement.length_squared()>9
		var radius := lerpf(2.45,1.7,boldness) if mode==Mode.REST else lerpf(1.6,0.95,boldness)
		if rushing and distance_sq < radius*radius:
			alert(eye,"Fast approach")
		elif mode == Mode.REST:
			var close := lerpf(0.85,0.48,boldness)+0.12*fear-0.18*fatigue
			if distance_sq < close*close:
				alert(eye,"Too close")
		elif mode == Mode.ROAM and still_time>2 and fear<0.2:
			timer -= dt*minf(2.0,(still_time-2)*0.8)
	if mode != Mode.FLEE and mode != Mode.STUN:
		fear = maxf(0,fear-dt*0.08)
	if mode == Mode.REST:
		fatigue = maxf(0,fatigue-dt*0.16)
	elif is_buzzing() and not free_flight:
		var effort := 0.018
		match mode:
			Mode.APPROACH: effort = 0.03
			Mode.PASS: effort = 0.055
			Mode.FLEE: effort = 0.14
		fatigue = minf(1,fatigue+dt*effort)
		if fatigue >= 0.75 and (mode == Mode.ROAM or mode == Mode.APPROACH):
			seek_wall()
	if timer <= 0 and reaction <= 0:
		match mode:
			Mode.ROAM:
				if free_flight:
					roam()
				elif fear > 0.1+0.55*persistence:
					timer = 0.25
				elif not allowed:
					if randf() < 0.15+0.4*rest_preference:
						seek_wall()
					else:
						roam()
				else:
					side = open_side if open_side != 0 else (-1.0 if randf()<0.5 else 1.0)
					mode = Mode.APPROACH
					timer = 4.0
			Mode.PASS:
				seek_wall()
			Mode.FLEE:
				if fatigue >= 0.75 or fear > 0.15+0.65*persistence:
					seek_wall()
				else:
					roam()
					timer = lerpf(3.5,0.65,persistence)
			Mode.STUN:
				flee(eye)
			Mode.REST:
				take_off()
				roam()
			_:
				roam()

	var speed := 1.25
	var steering := 10.0
	match mode:
		Mode.ROAM:
			commitment -= dt
			if commitment <= 0:
				choose_move()
			match maneuver:
				Move.DRIFT: speed = 0.86
				Move.HOVER: speed = minf(0.55,position.distance_to(goal)*4)
				Move.DART:
					speed = 3.6
					steering = 20
				Move.ZIGZAG:
					goal = (position+heading+heading.cross(Vector3.UP)*sin(commitment*TAU*2)).clamp(LOW,HIGH)
					speed = 1.85
					steering = 18
				Move.CIRCLE:
					goal = (position+heading.rotated(Vector3.UP,(1.45-commitment)*TAU/1.45)).clamp(LOW,HIGH)
					speed = 1.65
				Move.GLIDE: speed = 1.55
				Move.DIVE, Move.ASCEND: speed = 1.75
		Mode.APPROACH:
			var begin_pass := false
			if hesitation > 0:
				hesitation = maxf(0,hesitation-dt)
				begin_pass = hesitation == 0
				speed = minf(0.6,position.distance_to(goal)*4)
				steering = 18
			else:
				var baited := still_time>=2 and fear<0.2
				goal = eye + right*side*lerpf(0.72,0.3,boldness)
				if baited:
					goal -= camera.basis.z*0.7
				goal = goal.clamp(LOW,HIGH)
				speed = 2.05
				if baited and position.distance_to(goal)<0.2:
					hesitation = 0.36
					timer = maxf(timer,hesitation+2*dt)
				elif not baited and position.distance_to(goal)<0.42:
					begin_pass = true
			if begin_pass:
				mode = Mode.PASS
				goal = (eye - right*side*1.4 - camera.basis.z*0.68).clamp(LOW,HIGH)
				timer = 0.78
		Mode.PASS:
			speed = minf(3.35,position.distance_to(goal)*6)
			steering = 18
		Mode.FLEE:
			speed = minf(5.5-2.2*fatigue,position.distance_to(goal)*7)
			steering = 29-10*fatigue
		Mode.LAND:
			var distance_left := position.distance_to(goal)
			speed = minf(2.15,distance_left*5)
			if distance_left < 0.055:
				position = goal
				mode = Mode.REST
				timer = lerpf(2.0,6.0,rest_preference)+4.0*fatigue
				velocity = Vector3.ZERO
				# Local up points away from the wall, nose points up.
				basis = Basis(Vector3.FORWARD,Vector3.LEFT,Vector3.UP) if goal.x == HIGH.x else Basis(Vector3.RIGHT,Vector3.FORWARD,Vector3.UP)
				model.rotation = Vector3.ZERO
		Mode.STUN:
			velocity.y -= 11*dt

	var flying := is_buzzing()
	if flying:
		var desired := position.direction_to(goal)*speed
		if mode == Mode.ROAM and maneuver == Move.DRIFT:
			desired += Vector3(sin(phase*5),sin(phase*7),cos(phase*5))*0.28
		# Climb before reaching the blanket or the taller headboard.
		var ahead := position+desired*0.32
		if absf(ahead.x+4)<1.65 and absf(ahead.z)<2.32:
			var clearance := 1.88 if ahead.z < -1.4 else 1.32
			if ahead.y < clearance:
				desired.y = minf(2.6,(clearance-position.y)*4)
		velocity = velocity.move_toward(desired,dt*steering)
	var next := (position+velocity*dt).clamp(LOW,HIGH)
	if mode == Mode.ROAM:
		for axis in 3:
			if (next[axis] == LOW[axis] and velocity[axis]<0) or (next[axis] == HIGH[axis] and velocity[axis]>0):
				velocity[axis] *= -0.4
				commitment = 0
	if absf(next.x+4)<1.55 and absf(next.z)<2.18:
		var top := 1.82 if next.z < -1.52 else 1.24
		if flying and position.y < top and next.y < top:
			# Brake at the edge and climb instead of snapping up onto the bed.
			velocity = Vector3.UP*maxf(1.5,velocity.y)
			next = position+velocity*dt
		else:
			next.y = maxf(next.y,top)
	if mode==Mode.STUN and next.y >= position.y and velocity.y<0:
		velocity = Vector3.ZERO
	position = next
	acceleration = (velocity-old_velocity)/maxf(dt,0.0001)
	var pace := velocity.length()
	flap_phase += dt*(75+pace*7)
	var flap := sin(flap_phase)*0.8 if flying else 0.0
	if mode == Mode.REST and reaction>0:
		flap = 0.22+0.14*sin(phase*55)
	left.rotation.z = -flap
	right_wing.rotation.z = flap
	if flying:
		rotation = Vector3.ZERO
		if velocity.length_squared() > 0.1:
			model.rotation.y = lerp_angle(model.rotation.y,atan2(velocity.x,velocity.z),minf(1,dt*9))
		model.rotation.x = lerpf(model.rotation.x,-velocity.y*0.13,minf(1,dt*8))
		model.rotation.z = lerpf(model.rotation.z,clampf(-acceleration.dot(model.basis.x.normalized())*0.032,-0.5,0.5),minf(1,dt*9))
	elif mode == Mode.STUN:
		rotation.z = PI
	update_wings(eye.distance_squared_to(position),pace,quiet)

func update_wings(distance_squared: float, pace: float, quiet: bool) -> void:
	if quiet or not is_buzzing():
		voice.volume_db = -80
		return
	# Base falloff halves amplitude at 38 cm before the close-pass boosts.
	var gain := 1.0/(1.0+distance_squared/(0.38*0.38))
	var close_boost_db := 4.0*(1.0-smoothstep(0.4*0.4,0.8*0.8,distance_squared))
	close_boost_db += 2.0*(1.0-smoothstep(0.3*0.3,0.4*0.4,distance_squared))
	voice.volume_db = -7.0+wing_trim_db+linear_to_db(gain)+close_boost_db
	voice.pitch_scale = pitch*(1.0+minf(pace,5.0)*0.012)
	if not voice.playing:
		voice.play(wing_offset)
