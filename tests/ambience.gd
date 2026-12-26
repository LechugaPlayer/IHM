extends SceneTree

var failures := 0

func check(ok: bool, what: String) -> void:
	if not ok:
		failures += 1
		push_error(what)

func _initialize() -> void:
	var game := preload("res://src/game/environment/bedroom.tscn").instantiate()
	root.add_child(game)
	await process_frame
	game.set_physics_process(false)
	var mix = game.ambience
	check(not mix.active,"Silent start menu")
	var limiter := AudioServer.get_bus_effect(0,0) as AudioEffectHardLimiter
	check(limiter != null and limiter.pre_gain_db == 4 and limiter.ceiling_db == -1,"Master protection")
	game.start_night()
	seed(1234)
	var expected := randi()
	seed(1234)
	mix.rng.seed = 426
	mix.tick(0.02,true,false)
	for player in [mix.room,mix.news,mix.crickets,mix.cicadas,mix.fan]:
		check(player.playing and player.stream.loop,"Loop running")
	mix.tick(0.02,false,false)
	check(not mix.fan.playing,"Fan off")
	mix.walk(1.6,false)
	check(mix.feet.playing,"Footfall")
	mix.rustle()
	check(mix.fabric.playing,"Sheets")
	var counts := {}
	for i in 50:
		mix.street.stop()
		mix.outside_event()
		if mix.street.stream in mix.BARKS:
			counts[mix.barks] = true
		check(mix.outside_wait >= 0.65 and mix.outside_wait <= 26,"Event interval")
	check(counts.size()==3,"One to three barks")
	mix.tick(0.25,false,true)
	check(not mix.street.playing and mix.barks==0 and mix.duck==10,"Warning priority")
	mix.talk_wait = 0
	mix.tick(0.02,false,false)
	check(mix.talk.playing,"Conversation starts")
	mix.outside_wait = 0
	mix.tick(0.02,false,false)
	check(not mix.street.playing,"No overlapping events")
	check(randi()==expected,"Independent sound RNG")
	game.pause_play(true)
	check(mix.room.stream_paused,"Pause")
	game.pause_play(false)
	check(not mix.room.stream_paused,"Resume")
	var event := InputEventKey.new()
	event.keycode = KEY_M
	event.pressed = true
	game._unhandled_input(event)
	for player in mix.get_children():
		check(not player.playing,"Mute")
	game._unhandled_input(event)
	game._physics_process(0.02)
	check(mix.active,"Unmute")
	game.remaining = 0.01
	game._physics_process(0.02)
	check(game.done and not mix.active,"Morning silence")
	game.queue_free()
	await create_timer(0.4).timeout
	if failures==0:
		print("PASS ambience, fan, feet, bed, random events, warnings, RNG, pause, mute and morning")
	quit(failures)
