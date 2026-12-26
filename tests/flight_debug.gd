extends SceneTree

var failures := 0

func check(ok: bool) -> void:
	if not ok:
		failures += 1
		push_error("Flight check failed")

func press(game: Node3D, key: Key) -> void:
	var event := InputEventKey.new()
	event.keycode = key
	event.pressed = true
	game._unhandled_input(event)

func _initialize() -> void:
	var game := preload("res://src/game/environment/bedroom.tscn").instantiate()
	root.add_child(game)
	await process_frame
	game.set_physics_process(false)
	game.start_night()
	check(game.inspector == null)
	press(game,KEY_F1)
	var panel: Node2D = game.inspector
	press(game,KEY_F3)
	press(game,KEY_F3)
	check(panel.selected == game.bugs[1])
	var cap: float = game.bugs[0].voice.max_db
	var nearby: int = game.nearby_buzzers()
	press(game,KEY_J)
	check(game.bugs[0].voice.max_db == -80 and game.bugs[1].voice.max_db == cap)
	check(game.nearby_buzzers() == nearby)
	press(game,KEY_K)
	check(game.bugs[0].voice.max_db == cap and game.bugs[1].voice.max_db == -80)
	panel.selected.position = game.room.camera.position-game.room.camera.basis.x*0.12
	panel.record()
	check(is_equal_approx(panel.closest,0.12) and panel.closest_side == "left")
	press(game,KEY_L)
	check(panel.closest == INF)
	press(game,KEY_F8)
	var before: float = game.remaining
	game._physics_process(1.0/60)
	check(game.remaining == before)
	press(game,KEY_F9)
	game._physics_process(1.0/60)
	game._physics_process(1.0/60)
	check(is_equal_approx(game.remaining,before-1.0/60))
	press(game,KEY_F1)
	check(game.bugs[1].voice.max_db == cap)
	check(not panel.visible and not panel.frozen)
	game.start_night(true)
	press(game,KEY_F1)
	press(game,KEY_F4)
	var first := Vector3.ZERO
	for attempt in 2:
		press(game,KEY_F5)
		for i in 45:
			game._physics_process(1.0/60)
		check(panel.trail.size() == 45)
		if attempt == 0:
			first = game.bugs[0].position
		else:
			check(first == game.bugs[0].position)
	if DisplayServer.get_name() != "headless":
		await RenderingServer.frame_post_draw
		var image := root.get_texture().get_image()
		image.resize(896,504)
		image.save_png("res://build/flight.png")
	press(game,KEY_F5)
	press(game,KEY_F1)
	for i in 45:
		game._physics_process(1.0/60)
	check(first == game.bugs[0].position)
	press(game,KEY_F1)
	game.bugs[0].position = game.room.camera.position-game.room.camera.basis.z*0.8
	game.strike(game.bugs[0],0.0)
	game._physics_process(1.0/60)
	check(panel.selected == null and panel.trail.is_empty())
	for i in 100:
		game._physics_process(1.0/60)
	check(panel.selected == game.bugs[0])
	press(game,KEY_F7)
	var phase: float = panel.selected.phase
	for i in 4:
		game._physics_process(1.0/60)
	check(is_equal_approx(panel.selected.phase,phase+1.0/60))
	game.swats.stop_all()
	game.ambience.stop_all()
	game.bugs[0].voice.stop()
	await create_timer(0.35).timeout
	if failures == 0:
		print("PASS flight overlay, stepping, seed replay, trail, respawn and slow motion")
	quit(failures)
