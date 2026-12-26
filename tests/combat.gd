extends SceneTree

var failures := 0

func check(ok: bool, description: String) -> void:
	if ok:
		print("PASS ",description)
	else:
		failures += 1
		push_error(description)

func _initialize() -> void:
	var game := preload("res://src/game/environment/bedroom.tscn").instantiate()
	root.add_child(game)
	await process_frame
	game.set_physics_process(false)
	game.muted = true
	game.loud_chance = 1.0
	var camera: Camera3D = game.room.camera
	var click := InputEventMouseButton.new()
	click.button_index = MOUSE_BUTTON_LEFT
	for hz in [30,60,120]:
		var dt: float = 1.0/hz
		game.start_night(true)
		game.weapon = game.Weapon.ELECTRIC
		var insect = game.bugs[0]
		insect.position = Vector3(4,1,-3)
		click.pressed = true
		game._unhandled_input(click)
		for i in roundi(0.65*hz):
			game._physics_process(dt)
		check(not game.impact and game.charging,"Missed sweep finishes while held at %d Hz" % hz)
		insect.position = camera.to_global(Vector3(-0.45,0,-1.4))
		click.pressed = false
		game._unhandled_input(click)
		game._physics_process(dt)
		check(game.bugs.has(insect) and insect.reaction==0,"Release cannot hit or scare at %d Hz" % hz)

	for blocker in ["far","stunned","resting"]:
		game.start_night(true)
		game.weapon = game.Weapon.ELECTRIC
		game.charging = true
		var center = game.bugs[0]
		center.position = camera.to_global(Vector3(0,0,-3 if blocker=="far" else -1))
		if blocker=="stunned":
			center.stun(Vector3.ZERO)
		elif blocker=="resting":
			center.mode = center.Mode.REST
		game.spawn_bug(camera.to_global(Vector3(0.08,0,-1)),1)
		var flyer = game.bugs[1]
		game.pick()
		check(game.target==flyer,"Held prompt ignores %s insect" % blocker)
		game._physics_process(1.0/60)
		check(game.bugs.size()==1 and game.bugs[0]==center,"Held zap bypasses %s insect" % blocker)

	game.start_night(true)
	game.weapon = game.Weapon.ELECTRIC
	var sitter = game.bugs[0]
	sitter.mode = sitter.Mode.REST
	sitter.timer = 2
	sitter.position = camera.to_global(Vector3(-0.91,0.1,-1.9))
	click.pressed = true
	game._unhandled_input(click)
	for i in 10:
		game._physics_process(1.0/60)
	check(game.bugs.is_empty(),"Held swing still connects at the far end of the physical arc")
	game.start_night(true)
	game.weapon = game.Weapon.ELECTRIC
	var stunned = game.bugs[0]
	stunned.position = camera.to_global(Vector3(0,0,-1))
	stunned.stun(Vector3.ZERO)
	game._unhandled_input(click)
	click.pressed = false
	game._unhandled_input(click)
	for i in 10:
		game._physics_process(1.0/60)
	check(game.bugs.is_empty() and not game.charging,"Quick tap can finish a stunned insect without charging")
	quit(failures)
