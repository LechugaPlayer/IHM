extends SceneTree

const Bug = preload("res://src/game/mosquito/mosquito.gd")
const DT := 1.0/60
var failures := 0

func check(ok: bool, message: String) -> void:
	if ok:
		print("PASS ",message)
	else:
		failures += 1
		push_error(message)

func _initialize() -> void:
	var game := preload("res://src/game/environment/bedroom.tscn").instantiate()
	root.add_child(game)
	await process_frame
	game.set_physics_process(false)
	game.muted = true
	seed(426)
	game.start_night(true)
	var cam: Camera3D = game.room.camera
	var b: Bug = game.bugs[0]
	for i in 360:
		game._physics_process(DT)
		if b.hesitation>0:
			break
	check(b.hesitation>0 and game.in_reach(b),"Seed 426 reaches a hover from an untouched practice start")
	for i in 24:
		game._physics_process(DT)
	check(b.mode==Bug.Mode.PASS,"Ignoring the hover lets the pass continue")
	game.start_night(true)
	b = game.bugs[0]
	b.timer = 7
	for i in 180:
		cam.rotate_y(0.002)
		game._physics_process(DT)
	check(game.still_time>2.9 and b.timer<3.8,"Looking around preserves bait and shortens roaming")
	var click := InputEventMouseButton.new()
	click.button_index = MOUSE_BUTTON_LEFT
	click.pressed = true
	game._unhandled_input(click)
	game._physics_process(DT)
	check(game.still_time==0 and b.reaction==0,"Swing resets bait without a dodge at windup")
	game.start_night(true)
	b = game.bugs[0]
	b.boldness = 0.5
	b.timer = 5
	b.fear = 0.8
	b.fly(DT,cam,true,Vector3.ZERO,6)
	check(is_equal_approx(b.timer,5-DT),"Fear suppresses bait")
	b.fear = 0
	b.mode = Bug.Mode.APPROACH
	b.position = cam.to_global(Vector3(0.51,0,-2))
	for i in 120:
		b.fly(DT,cam,true,Vector3.ZERO,4)
		if b.hesitation>0:
			break
	check(b.hesitation>0 and game.in_reach(b),"Bait creates a reachable hover")
	var hover := b.goal
	cam.look_at(b.position)
	for i in 10:
		b.fly(DT,cam,true,Vector3.ZERO,4)
	check(b.goal==hover and b.hesitation>0,"Aiming does not drag the hover")
	game.clap_chance = 1
	game.sweep_contact(0,0)
	check(game.bugs.is_empty(),"Bare hands intercept the hover")
	for speed in [1.9,4.8]:
		game.start_night(true)
		b = game.bugs[0]
		b.position = Vector3(0,1.5,4.2)
		b.mode = Bug.Mode.REST
		b.timer = 7
		b.boldness = 0.5
		cam.position = Vector3(0,1.5,1.6)
		cam.look_at(b.position)
		var warning := false
		while cam.position.z<3.12:
			cam.position.z += speed*DT
			b.fly(DT,cam,true,Vector3.BACK*speed)
			if b.reaction>0 and b.mode==Bug.Mode.REST and not b.is_buzzing() and b.left.rotation.z!=0:
				warning = true
		if speed<2:
			check(b.mode==Bug.Mode.REST and b.reaction==0 and game.in_reach(b),"Crawl to the same perch enters clap range undetected")
			game.sweep_contact(0,0)
			check(game.bugs.is_empty(),"Stalked sitter can be clapped")
		else:
			check(warning,"Rushing starts a silent wing warning")
			for i in 20:
				b.fly(DT,cam,true)
			check(b.mode==Bug.Mode.FLEE and b.trigger=="Fast approach","The same perch reacts to rushing")
	game.start_night(true)
	b = game.bugs[0]
	b.position = cam.to_global(Vector3(0.7,0,-1))
	game.sweep_contact(0,0)
	check(b.reaction>0 and b.mode!=Bug.Mode.FLEE,"Miss schedules a delayed response")
	b.stun(Vector3.DOWN)
	game.sweep_contact(0,0)
	for i in 30:
		b.fly(DT,cam,true)
	check(b.mode==Bug.Mode.STUN and b.reaction==0,"A pending scare and a new miss cannot cancel stun")
	quit(failures)
