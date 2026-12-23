extends SceneTree

func _initialize() -> void:
	var game := preload("res://src/game/environment/bedroom.tscn").instantiate()
	root.add_child(game)
	await process_frame
	game.start_night()
	game.stars = 1
	game.won = true
	game.done = true
	game.shop.visible = true
	await RenderingServer.frame_post_draw
	root.get_texture().get_image().save_png("res://build/shop-preview.png")
	quit()
