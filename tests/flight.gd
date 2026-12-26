extends SceneTree

const Bug = preload("res://src/game/mosquito/mosquito.gd")
var failures := 0

func check(ok: bool, message: String) -> void:
	if not ok:
		push_error(message)
		failures += 1
	else:
		print("PASS ",message)

func _initialize() -> void:
	var game := preload("res://src/game/environment/bedroom.tscn").instantiate()
	root.add_child(game)
	await process_frame
	game.set_physics_process(false)
	game.start_night(true)
	game.muted = true
	var event := InputEventKey.new()
	event.pressed = true
	event.keycode = KEY_F1
	game._unhandled_input(event)
	game.inspector.handle(KEY_F6)
	var b: Bug = game.bugs[0]
	var camera: Camera3D = game.room.camera
	var seen := {}
	var valid := true
	var farthest := 0.0
	var dt := 1.0/60
	for i in 7200:
		var before := b.position
		b.fly(dt,camera,true)
		farthest = maxf(farthest,before.distance_to(b.position))
		seen[b.maneuver] = true
		valid = valid and b.mode == Bug.Mode.ROAM and b.position == b.position.clamp(Bug.LOW,Bug.HIGH)
		if absf(b.position.x+4)<1.55 and absf(b.position.z)<2.18:
			valid = valid and b.position.y >= (1.819 if b.position.z < -1.52 else 1.239)
	check(valid and seen.size()==8,"Two minutes of free flight, all eight moves and room bounds")
	print("Largest free flight step ",farthest)
	check(farthest < 0.07,"No abrupt free flight displacement")
	b.position = Vector3(-2.44,0.6,0)
	b.velocity = Vector3.LEFT*3
	b.goal = Vector3(-4,0.6,0)
	b.maneuver = Bug.Move.GLIDE
	b.timer = 1
	b.commitment = 1
	b.fly(dt,camera,true)
	check(b.position.x >= -2.45 and b.position.y < 0.67 and b.velocity.y>0,"Climb at the bed edge without teleporting")
	b.position = Vector3(5.71,2,0)
	b.velocity = Vector3.RIGHT*2
	b.goal = Vector3(5.72,2,0)
	b.fly(dt,camera,true)
	check(b.velocity.x<0 and b.commitment==0,"Turn away from a wall instead of pushing into it")
	game.inspector.handle(KEY_F5)
	check(game.bugs[0].free_flight,"Replay keeps free flight")
	game.inspector.handle(KEY_F6)
	b = game.bugs[0]
	check(not b.free_flight,"Practice resumes attraction")
	b.mode = Bug.Mode.APPROACH
	b.timer = 2
	b.position = camera.position+camera.basis.x*b.side*0.48
	b.fly(dt,camera,true)
	var goal := b.goal
	camera.rotate_y(1.5)
	for i in 20:
		b.fly(dt,camera,true)
	check(b.mode==Bug.Mode.PASS and b.goal==goal,"Committed pass ignores camera turn")
	for wall in [Vector3(5.72,2,0),Vector3(0,2,4.2)]:
		b.mode = Bug.Mode.LAND
		b.timer = 5
		b.velocity = Vector3.ZERO
		b.position = Vector3(0,2,0)
		b.goal = wall
		for i in 300:
			b.fly(dt,camera,true)
			if b.mode == Bug.Mode.REST:
				break
		check(b.mode==Bug.Mode.REST and b.position==wall and b.basis.z==Vector3.UP and b.basis.determinant()>0.99,"Upright wall landing")
		b.timer = 0
		b.fly(dt,camera,true)
		check(b.velocity.dot(wall-Vector3(0,2,0))<0,"Takeoff moves away from wall")
	game.start_night()
	check(not game.inspector.free_flight and not game.bugs[0].free_flight,"Night restores normal flight")
	quit(failures)
