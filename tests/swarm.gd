extends Node

const DT := 1.0/60
var failures := 0

func check(ok: bool, message: String) -> void:
	if not ok:
		failures += 1
		push_error(message)

func _ready() -> void:
	var game := preload("res://src/game/environment/bedroom.tscn").instantiate()
	add_child(game)
	game.set_physics_process(false)
	game.swats.audio_rng.seed = 88
	for count in [1,6,9,20,50]:
		seed(426)
		game.start_night(true)
		game.practice = false
		while game.bugs.size() < count:
			game.spawn_bug(Vector3.ZERO,2.0)
		await get_tree().process_frame
		var eye: Vector3 = game.room.camera.position
		for i in count:
			var bug = game.bugs[i]
			bug.position = eye+Vector3.RIGHT*(0.38 if i==0 else 1.51)
			bug.update_wings(eye.distance_squared_to(bug.position),1,false)
		var first = game.bugs[0]
		var near_db: float = first.voice.volume_db
		var before := background(game)
		game.mix_wings()
		var after := background(game)
		check(first.voice.volume_db == near_db,"Crowd changed the close pass")
		check(absf(after-minf(before,0.004)) < 0.00001,"Background power")
		check(game.nearby_buzzers()==1,"Sleep count changed")
		for bug in game.bugs:
			bug.update_wings(eye.distance_squared_to(bug.position),1,false)
		game.fan_on = true
		game.mix_wings()
		check(is_equal_approx(first.voice.volume_db,near_db-6),"Fan level")
		game.fan_on = false
		for tick in 180:
			game.update_flight(DT,Vector3.ZERO)
			if tick%30==0:
				await get_tree().process_frame
		for bug in game.bugs:
			check(is_finite(bug.voice.volume_db) and bug.voice.volume_db < 0,"Invalid wing level")
		for bug in game.bugs:
			bug.voice.stop()
		print("SWARM ",count," background power ",before," -> ",after)
	game.queue_free()
	await get_tree().create_timer(0.5).timeout
	print("SWARM COMPLETE failures=",failures)
	get_tree().quit(failures)

func background(game: Node) -> float:
	var power := 0.0
	for i in range(1,game.bugs.size()):
		var gain: float = game.bugs[i].voice.volume_linear
		power += gain*gain
	return power
