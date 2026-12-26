extends SceneTree

var failures := 0

func check(ok: bool, message: String) -> void:
	if not ok:
		failures += 1
		push_error(message)

func _initialize() -> void:
	var game := preload("res://src/game/environment/bedroom.tscn").instantiate()
	root.add_child(game)
	await process_frame
	game.set_physics_process(false)
	game.start_night(true)
	var bug = game.bugs[0]
	var sample = bug.voice.stream
	check(game.WINGS.has(sample) and bug.wing_offset >= 0 and bug.wing_offset < sample.get_length(),"Loop and offset")
	check(bug.pitch >= 0.94 and bug.pitch <= 1.06 and absf(bug.wing_trim_db)<=1.5,"Individual pitch and gain")
	bug.update_wings(0,0,false)
	var peak: float = bug.voice.volume_db
	check(is_equal_approx(peak,-1.0+bug.wing_trim_db),"Closest pass gains 6 dB")
	for distance in [0.3,0.35,0.4]:
		bug.update_wings(distance*distance,0,false)
		var base: float = -7.0+bug.wing_trim_db+linear_to_db(1.0/(1.0+distance*distance/(0.38*0.38)))
		var extra: float = bug.voice.volume_db-base-4.0
		if distance == 0.35:
			check(extra>0 and extra<2,"Inner taper")
		else:
			check(absf(extra-(2.0 if distance==0.3 else 0.0))<0.001,"Inner boost boundary")
	for distance in [0.6,0.8,1.5,3.0]:
		bug.update_wings(distance*distance,0,false)
		var baseline: float = -7.0+bug.wing_trim_db+linear_to_db(1.0/(1.0+distance*distance/(0.38*0.38)))
		var boost: float = bug.voice.volume_db-baseline
		check((boost>0 and boost<4) if distance<0.8 else absf(boost)<0.001,"Close boost at %.1f m" % distance)
	bug.update_wings(2.25,10,false)
	check(bug.voice.volume_db < peak-24,"Quiet at sleep boundary")
	check(is_equal_approx(bug.voice.pitch_scale,bug.pitch*1.06),"Pitch cap")
	bug.update_wings(0,0,true)
	check(bug.voice.volume_db <= -80,"Mute overrides proximity")
	bug.mode = bug.Mode.REST
	bug.update_wings(0,0,false)
	check(bug.voice.volume_db <= -80,"Rest")
	bug.mode = bug.Mode.ROAM
	bug.update_wings(0,0,false)
	check(bug.voice.stream == sample and is_equal_approx(bug.voice.volume_db,peak),"Same voice after takeoff")
	bug.stun(Vector3.RIGHT)
	check(bug.voice.volume_db <= -80,"Immediate stun")
	if failures == 0:
		print("PASS wing identity, distance, pitch, mute and transitions")
	quit(failures)
