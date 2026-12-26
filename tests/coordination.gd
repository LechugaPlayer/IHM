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

func active(bugs: Array) -> int:
	var count := 0
	for b in bugs:
		if b.mode==Bug.Mode.APPROACH or b.mode==Bug.Mode.PASS:
			count += 1
	return count

func _initialize() -> void:
	var game := preload("res://src/game/environment/bedroom.tscn").instantiate()
	root.add_child(game)
	await process_frame
	game.set_physics_process(false)
	game.muted = true
	seed(426)
	game.start_night()
	for b in game.bugs:
		b.timer = 0
	game.update_flight(DT,Vector3.ZERO)
	check(active(game.bugs)==1,"Simultaneous requests admit only one mosquito")
	var first: Bug = game.bugs[0]
	var second: Bug = game.bugs[1]
	for i in 38:
		second.roam()
		second.timer = 0
		game.update_flight(DT,Vector3.ZERO)
	check(active(game.bugs)==1,"Second approach waits at least 0.65 seconds")
	for i in 2:
		second.roam()
		second.timer = 0
		game.update_flight(DT,Vector3.ZERO)
		if second.mode==Bug.Mode.APPROACH:
			break
	check(active(game.bugs)==2 and second.side==-first.side,"Second visitor chooses the other ear")
	first.flee(game.room.camera.position)
	var third: Bug = game.bugs[2]
	third.roam()
	third.timer = 0
	game.approach_delay = 0
	game.update_flight(DT,Vector3.ZERO)
	check(active(game.bugs)==1 and game.visitors==2,"Retreat does not trigger immediate replacement")
	second.position = game.room.camera.to_global(Vector3(0,0,-0.8))
	game.strike(second,0.0)
	game.update_flight(DT,Vector3.ZERO)
	check(active(game.bugs)==0 and game.approach_delay>=1.2,"Killing the last visitor starts a recovery gap")
	for i in 60:
		third.roam()
		third.timer = 0
		game.update_flight(DT,Vector3.ZERO)
	check(active(game.bugs)==0,"No deliberate visit during the gap")
	game.start_night(true)
	game.bugs[0].timer = 0
	game.update_flight(DT,Vector3.ZERO)
	check(game.visitors==0 and game.approach_delay==0 and active(game.bugs)==1,"Practice ignores swarm pacing")
	game.start_night()
	game.room.kid.position.x = -3
	game.bedtime()
	game.fan_on = true
	for i in game.bugs.size():
		game.bugs[i].position = game.room.camera.position if i<3 else Vector3.ZERO
	check(game.nearby_buzzers()==3,"Incidental flight still counts toward sleep")
	game.tick_night(1.6)
	check(not game.sleeping,"Three nearby flyers can still interrupt fan-assisted sleep")
	for count in [6,9]:
		game.starting_count = count
		var peak := 0
		var quiet := 0
		var crowded := 0
		var passes := 0
		for run in 6:
			seed(426+run)
			game.start_night()
			for i in 3600:
				game._physics_process(DT)
				peak = maxi(peak,active(game.bugs))
				var near: int = game.nearby_buzzers()
				quiet += int(near==0)
				crowded += int(near>=3)
				for b in game.bugs:
					passes += int(b.mode==Bug.Mode.PASS and b.timer==0.78)
		check(peak==2 and quiet>0 and passes>0,"%d mosquitoes have gaps, passes and at most two visitors" % count)
		print("No nearby %.1f%%, three or more %.1f%%, passes %d" % [quiet/216.0,crowded/216.0,passes])
		await process_frame
	quit(failures)
