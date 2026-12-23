extends SceneTree

func _initialize() -> void:
	var game := preload("res://src/game/environment/bedroom.tscn").instantiate()
	root.add_child(game)
	await process_frame
	var args := OS.get_cmdline_user_args()
	if args.has("final") or args.has("grounded") or args.has("play") or args.has("bed") or args.has("practice"):
		game.start_night(args.has("practice"))
		game.muted = true
		if args.has("final") or args.has("grounded"):
			game.remaining = 0.01 if args.has("grounded") else 4.5
		if args.has("clap"):
			game.set_physics_process(false)
			game.swing = 0.34
			game.pose()
			game.hud.queue_redraw()
		if args.has("electric"):
			game.weapon = game.Weapon.ELECTRIC
			game.charging = true
		if args.has("impact"):
			game.swing = 0.34
			game.strike(game.bugs[0],0.0)
		if args.has("bed"):
			game.room.kid.position.x = -3
			game.bedtime()
		await physics_frame
		await process_frame
	await RenderingServer.frame_post_draw
	var img := root.get_texture().get_image()
	img.resize(896,504)
	img.save_png("res://build/room.png")
	for insect in game.bugs:
		insect.voice.stop()
	await create_timer(0.15).timeout
	quit()
