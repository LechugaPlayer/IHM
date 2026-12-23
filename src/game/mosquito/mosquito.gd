extends Node3D

enum Mode { ROAM, APPROACH, PASS, FLEE, LAND, REST, STUN }
var mode := Mode.ROAM
var timer := 0.0
var goal := Vector3.ZERO
var velocity := Vector3.ZERO
var phase := randf()*TAU
var pitch := randf_range(0.87,1.09)
var model := preload("res://assets/mosquitoes/Mosquito.glb").instantiate()
var left: Node3D
var right_wing: Node3D
var voice := AudioStreamPlayer3D.new()
var side := 1.0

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
	timer = delay

func roam() -> void:
	mode = Mode.ROAM
	timer = randf_range(1.2,2.7)
	goal = Vector3(randf_range(-5,5),randf_range(0.65,2.85),randf_range(-3.4,3.4))

func flee(eye: Vector3) -> void:
	mode = Mode.FLEE
	timer = 0.55
	var away := (position-eye).normalized()
	goal = position + away*2.2 + Vector3(randf_range(-2,2),1,randf_range(-2,2))
	goal.y = clampf(goal.y, minf(position.y+0.8,3.2),3.2)
	velocity = (goal-position).normalized()*5.5

func stun(direction: Vector3) -> void:
	mode = Mode.STUN
	timer = randf_range(1.6,2.7)
	velocity = direction*2.6 + Vector3.DOWN
	voice.volume_db = -80

func is_buzzing() -> bool:
	return mode != Mode.STUN and mode != Mode.REST

func fly(dt: float, camera: Camera3D, quiet: bool) -> void:
	var eye := camera.position
	var right := camera.basis.x
	timer -= dt
	phase += dt
	if timer <= 0:
		match mode:
			Mode.ROAM:
				side = -1.0 if randf()<0.5 else 1.0
				mode = Mode.APPROACH
				timer = 4.0
			Mode.PASS, Mode.FLEE:
				mode = Mode.LAND
				goal = Vector3(randf_range(-4.6,4.6),randf_range(1.3,2.7),4.2)
				if randf()<0.5:
					goal = Vector3(5.72,randf_range(0.6,2.6),randf_range(-3,3))
				timer = 5.5
			Mode.STUN:
				flee(eye)
			_:
				roam()
	var speed := 1.25
	match mode:
		Mode.APPROACH:
			goal = eye + right*side*0.48
			speed = 2.05
			if position.distance_to(goal)<0.42:
				mode = Mode.PASS
				goal = eye - right*side*1.4 - camera.basis.z*0.68
				timer = 0.78
		Mode.PASS:
			speed = 3.35
		Mode.FLEE:
			speed = 5.5
		Mode.LAND:
			speed = 2.15
			if position.distance_to(goal)<0.16:
				mode = Mode.REST
				timer = randf_range(1.4,3.2)
				velocity = Vector3.ZERO
		Mode.REST:
			if position.distance_to(eye)<0.85:
				flee(eye)
		Mode.STUN:
			velocity.y -= 11*dt
	var flying := is_buzzing()
	if flying:
		var desired := (goal-position).normalized()*speed
		if mode == Mode.ROAM or mode == Mode.APPROACH:
			desired += Vector3(sin(phase*8),sin(phase*12),cos(phase*7))*0.63
		velocity = velocity.move_toward(desired,dt*15)
	var next := (position+velocity*dt).clamp(Vector3(-5.65,0.14,-3.68),Vector3(5.72,3.27,4.2))
	if absf(next.x+4)<1.55 and absf(next.z)<2.18:
		next.y = maxf(next.y,1.24)
	if mode==Mode.STUN and next.y >= position.y and velocity.y<0:
		velocity = Vector3.ZERO
	position = next
	var flap := sin(phase*91)*0.8 if flying else 0.0
	left.rotation.z = -flap
	right_wing.rotation.z = flap
	if flying and velocity.length_squared() > 0.1:
		model.rotation.y = lerp_angle(model.rotation.y,atan2(velocity.x,velocity.z),minf(1,dt*7))
	rotation.z = PI if mode==Mode.STUN else velocity.x*0.09
	var distance := eye.distance_to(position)
	voice.pitch_scale = pitch + velocity.length()*0.037 + sin(phase*18)*0.022
	voice.volume_db = -80 if quiet or not flying else clampf(-10-8*distance,-58,-12)
	if not quiet and flying and not voice.playing:
		voice.play(fmod(phase,1.0))
