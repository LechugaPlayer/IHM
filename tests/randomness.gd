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
	var click := InputEventMouseButton.new()
	click.button_index = MOUSE_BUTTON_LEFT
	click.pressed = true
	for trial in [427,426,428,429]:
		var survivors := -1
		var next_roll := 0
		for muted in [false,true]:
			seed(trial)
			game.start_night(true)
			game.muted = muted
			var insect = game.bugs[0]
			insect.position = game.room.camera.to_global(Vector3(0,0,-1))
			insect.mode = insect.Mode.REST
			insect.timer = 5
			game._unhandled_input(click)
			for i in 9:
				game._physics_process(1.0/60)
			check(game.hit,"Seed %d clap connects with mute %s" % [trial,muted])
			if not muted:
				survivors = game.bugs.size()
				next_roll = randi()
			else:
				check(game.bugs.size()==survivors,"Mute preserves seed %d hit outcome" % trial)
				check(randi()==next_roll,"Mute preserves subsequent gameplay rolls for seed %d" % trial)
	seed(123)
	var expected := randi()
	seed(123)
	game.swats.approach(4.5,false)
	check(randi()==expected,"Footsteps leave gameplay randomness untouched")
	var path := PackedVector3Array()
	for muted in [false,true]:
		seed(426)
		game.start_night(true)
		game.muted = muted
		game.bugs[0].position = Vector3(4,2,-3)
		game._unhandled_input(click)
		var same := true
		for tick in 180:
			game._physics_process(1.0/60)
			if muted:
				same = same and game.bugs[0].position==path[tick]
			else:
				path.append(game.bugs[0].position)
		if muted:
			check(same,"Muted and audible flight match for 180 ticks after a miss")
	game.swats.stop_all()
	await create_timer(0.4).timeout
	quit(failures)
