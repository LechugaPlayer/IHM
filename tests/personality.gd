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
	seed(426)
	game.start_night(true)
	var camera: Camera3D = game.room.camera
	var b: Bug = game.bugs[0]
	var key := InputEventKey.new()
	key.pressed = true
	key.keycode = KEY_F1
	game._unhandled_input(key)
	var panel: Node2D = game.inspector
	panel.record()
	panel.handle(KEY_F8)
	check(panel.personality(b).begins_with("~"),"Random visitor shows an approximate personality")
	panel.handle(KEY_F10)
	check(panel.personality(b)=="Ordinary","Exact preset has no approximation marker")
	check(b.aggression==0.5 and b.altitude==0.5,"Ordinary preset")
	panel.handle(KEY_RIGHT)
	check(panel.personality(b)=="~Ordinary","Editing a trait refreshes the name")
	check(is_equal_approx(b.aggression,0.55) and panel.preset==-1,"Live adjustment while frozen")
	panel.handle(KEY_UP)
	for i in 25:
		panel.handle(KEY_RIGHT)
	check(b.fatigue==1,"Fatigue editor clamps at maximum")
	for i in 6:
		panel.handle(KEY_F10)
		check(panel.personality(b)==panel.PRESETS[i],"Personality label matches preset")
	check(b.fatigue==1 and b.altitude==0.95,"Presets preserve condition")
	b.fatigue = 0
	b.aggression = 0
	seed(113)
	b.roam()
	var delay := b.timer
	b.aggression = 1
	seed(113)
	b.roam()
	check(b.timer<delay,"Aggression shortens undisturbed roaming")
	for value in [0.0,1.0]:
		b.position = Vector3(0,2,0)
		b.velocity = Vector3.ZERO
		b.boldness = value
		b.mode = Bug.Mode.APPROACH
		b.timer = 3
		b.fly(DT,camera,true)
		check(is_equal_approx(b.goal.distance_to(camera.position),0.72 if value==0 else 0.3),"Boldness sets ear distance")
		b.fear = 0
		b.fatigue = 0
		b.persistence = value
		b.flee(camera.position)
		check(b.fear>0 and b.fatigue>0,"A scare costs effort")
		b.timer = 0
		b.fly(DT,camera,true)
		check(b.mode==(Bug.Mode.LAND if value==0 else Bug.Mode.ROAM),"Persistence changes retry after the same scare")
		b.altitude = value
		b.seek_wall()
		check(b.goal.y<1.1 if value==0 else b.goal.y>2.6,"Altitude biases wall choice")
		b.position = b.goal
		b.rest_preference = value
		b.fatigue = 0.5
		b.fly(DT,camera,true)
		check(b.mode==Bug.Mode.REST and absf(b.timer-(4+4*value))<0.01,"Rest combines preference and exertion")
		var fear := b.fear
		b.fly(DT,camera,true)
		check(b.fear<fear and b.fatigue<0.5,"Silence allows recovery")
	b.roam()
	b.fatigue = 0
	b.fear = 0
	b.position = Vector3(4,2,0)
	for i in 4:
		b.flee(camera.position)
		while b.mode==Bug.Mode.FLEE:
			b.fly(DT,camera,true)
	check(b.fatigue>=0.75 and b.mode==Bug.Mode.LAND,"Four escapes force the persistent visitor to land")
	for i in 390:
		b.fly(DT,camera,true)
		if b.mode==Bug.Mode.REST:
			break
	check(b.mode==Bug.Mode.REST and b.timer>9,"Exhausted visitor reaches a long rest")
	b.fear = 0
	b.stun(Vector3.LEFT)
	check(b.fear>=0.8,"Surviving contact raises fear")
	quit(failures)
