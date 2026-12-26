extends SceneTree

const CLIPS := ["wings","swing","swing_fast","clap","slap","zap","step1","step2","step3","door","switch"]
const BANK = preload("res://src/game/environment/bedroom.gd").WINGS
var player := AudioStreamPlayer.new()
var info := Label.new()

func _initialize() -> void:
	root.window_input.connect(choose_clip)
	root.add_child(player)
	player.volume_db = -9
	root.add_child(info)
	info.position = Vector2(95,80)
	info.add_theme_font_size_override("font_size",26)
	info.modulate = Color("ffedc9")
	show_bank("Choose a key")

func show_bank(now: String) -> void:
	info.text = "I HATE MOSQUITOES     /     SOUND CHECK\n\n1   Wings (loop)           2   Swing             3   Quick swing\n\n4   Hand clap                 5   Swatter          6   Electric racket\n\n7   Footstep A               8   Footstep B    9   Footstep C\n\nD   Door                         F   Fan switch\n\nF1-F6   Enhanced wings A1-B3\n\nSpace   Stop                 Esc   Exit\n\n" + now

func choose_clip(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode >= KEY_F1 and event.keycode <= KEY_F6:
			player.stream = BANK[event.keycode-KEY_F1]
			player.play()
			show_bank(player.stream.resource_path.get_file())
			return
		var i := [KEY_1,KEY_2,KEY_3,KEY_4,KEY_5,KEY_6,KEY_7,KEY_8,KEY_9,KEY_D,KEY_F].find(event.keycode)
		if i >= 0:
			player.stream = load("res://assets/audio/"+CLIPS[i]+".wav")
			player.play()
			show_bank("Last selection    /    "+CLIPS[i])
		if event.keycode == KEY_SPACE:
			player.stop()
			show_bank("Stopped")
		if event.keycode == KEY_ESCAPE:
			quit()
