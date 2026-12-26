extends SceneTree

var failures := 0
func check(ok: bool, description: String) -> void:
	if not ok:
		failures += 1
		push_error(description)
	else:
		print("PASS ", description)

func _initialize() -> void:
	var g := preload("res://src/game/environment/bedroom.tscn").instantiate()
	root.add_child(g)
	await process_frame
	g.set_physics_process(false)
	check(g.WINGS.size()==6,"Six Enhanced recordings")
	for sample in g.WINGS:
		check(sample.loop_mode==AudioStreamWAV.LOOP_FORWARD and sample.get_length()>2.0,"Forward loop "+sample.resource_path)
	g.swats.approach(5.0,false)
	check(g.swats.hall.stream==g.swats.STEPS[0],"parent approach starts at the doorway")
	g.swats.approach(0.48,false)
	check(g.swats.hall.stream==g.swats.DOOR,"door cue at end of parent check")
	g.swats.stop_all()
	g.swats.approach(3.0,true)
	check(not g.swats.hall.playing,"muted check stays silent")
	g.swats.approach(0.0,false)
	check(g.swats.last_beat==-1,"footsteps reset for next visit")
	g.start_night()
	var motion := InputEventMouseMotion.new()
	motion.screen_relative = Vector2(100,5000)
	var yaw: float = g.room.camera.rotation.y
	g._unhandled_input(motion)
	check(g.room.camera.rotation.y < yaw and is_equal_approx(g.room.camera.rotation.x,-1.53),"mouse look and pitch limit")
	g.crawling = true
	g.view()
	check(is_equal_approx(g.room.camera.position.y,0.62),"crawl lowers eyes")
	g.start_night()
	g.bedtime()
	check(not g.sleeping,"remote sleep rejected")
	g.room.kid.position.x = -3
	g.bedtime()
	g.view()
	check(not g.room.arm.visible,"sleep hides racket")
	for bug in g.bugs:
		bug.position = Vector3.ZERO
	g.tick_night(1.6)
	check(g.sleeping and g.nearby_buzzers()==0,"distant mosquitoes do not interrupt sleep")
	g.tick_night(8.5)
	check(g.won and g.bugs.size()==6,"ten quiet seconds win with all mosquitoes distant")
	g.stars = 0
	g.start_night()
	g.room.kid.position.x = -3
	g.bedtime()
	var pillow: Vector3 = g.room.camera.position
	for bug in g.bugs:
		bug.position = Vector3.ZERO
	g.bugs[0].position = pillow + Vector3.RIGHT
	g.bugs[1].position = pillow + Vector3.UP*(g.wake_radius+0.01)
	g.bugs[2].position = pillow
	g.bugs[2].mode = g.bugs[2].Mode.REST
	g.bugs[3].position = pillow
	g.bugs[3].mode = g.bugs[3].Mode.STUN
	g.tick_night(1.6)
	check(g.sleeping and g.nearby_buzzers()==1,"silent insects and out-of-range flight do not count")
	g.bugs[1].position = pillow + Vector3.UP*(g.wake_radius-0.01)
	g.tick_night(0.1)
	check(not g.sleeping and g.slept == 0,"buzz interrupts sleep")
	g.make_noise(105)
	g.bedtime()
	g.tick_night(5.1)
	check(g.caught == 0 and not g.sleeping,"fake sleep fools parent despite buzzing")
	g.make_noise(105)
	var before: float = g.remaining
	g.tick_night(5.1)
	check(g.caught == 1 and is_equal_approx(before-g.remaining,13.1),"caught costs eight seconds")
	g.tick_night(100)
	check(g.done and g.grounded and g.caught==2 and g.stars==0,"final check grounds player out of bed")
	g.start_night()
	g.remaining = 5
	g.make_noise(105)
	check(g.final_check() and g.warning==0,"last five seconds use one final check")
	g.room.kid.position.x = -3
	g.bedtime()
	g.tick_night(5)
	check(g.done and not g.grounded and not g.won and g.stars==0,"pretending avoids grounding without earning a star")
	g.start_night()
	g.remaining = 10
	g.room.kid.position.x = -3
	g.bedtime()
	g.tick_night(10)
	check(g.won and not g.grounded and g.stars==1,"real sleep at deadline wins")
	g.stars = 0
	g.start_night()
	g.remaining = 12
	g.make_noise(105)
	g.tick_night(5)
	check(g.grounded and g.caught==1,"early visit consuming last seconds counts once")
	for in_bed in [false,true]:
		g.start_night()
		g.remaining = 9
		g.make_noise(100)
		g.tick_night(4.6)
		g._physics_process(1.0/60)
		check(not g.final_check() and g.swats.last_beat==9,"earlier inspection keeps countdown and door cue")
		if in_bed:
			g.room.kid.position.x = -3
			g.bedtime()
		g.tick_night(0.4)
		if in_bed:
			check(g.final_check() and g.caught==0,"final countdown resumes after fooling parents")
		else:
			check(g.grounded and g.caught==1,"overlapping visits penalize once")
	g.start_night()
	g.room.kid.position.x = -3
	g.bedtime()
	g.tick_night(6)
	g.warning = 4.5
	for buzzing in g.bugs:
		buzzing.position = g.room.camera.position
	g.tick_night(4.1)
	for buzzing in g.bugs:
		buzzing.position = Vector3.ZERO
	g.tick_night(0.1)
	check(g.sleeping and not g.done and is_equal_approx(g.slept,0.1),"disturbance resets quiet time while pretending")
	g.tick_night(9.9)
	check(g.won and g.stars==1 and g.caught==0,"fresh quiet streak wins after inspection")
	g.stars = 0
	g.start_night()
	var q := InputEventKey.new()
	q.pressed = true
	q.keycode = KEY_Q
	g._unhandled_input(q)
	check(g.weapon==0 and g.owned==0,"campaign starts with hands and Q cannot bypass locks")
	var bug: Node3D = g.bugs[0]
	bug.position = Vector3(0,5,1)
	g.strike(bug,0.01)
	check(g.bugs.size()==6,"above reach misses")
	bug.position = g.room.camera.position + g.room.camera.basis.z
	g.pick()
	check(g.target != bug,"insect behind player rejected")
	bug.position = g.room.camera.position - g.room.camera.basis.z
	g.pick()
	check(g.target==bug and g.in_reach(bug),"crosshair selects nearby mosquito")
	g.weapon = g.Weapon.SWATTER
	g.strike(bug,0.8)
	check(g.bugs.size()==6,"survives quiet swat")
	g.weapon = g.Weapon.ELECTRIC
	g.strike(bug,0.8)
	check(g.bugs.size()==5,"same roll loses to electric racket")
	while g.bugs.size()>2:
		g.bugs[0].position = g.room.camera.position - g.room.camera.basis.z
		g.strike(g.bugs[0],0.0)
	g.fan_on = true
	g.room.kid.position.x = -3
	g.bedtime()
	for close_bug in g.bugs:
		close_bug.position = g.room.camera.position + Vector3.RIGHT
	g.tick_night(9.9)
	check(not g.done and g.sleeping,"fan masks extra insect")
	g.tick_night(0.1)
	check(g.done and g.won and g.stars==1,"ten seconds earn star")
	var key := InputEventKey.new()
	key.pressed = true
	key.keycode = KEY_U
	g._unhandled_input(key)
	key.keycode = KEY_ENTER
	g._unhandled_input(key)
	check(g.night==2 and g.tolerance()==2 and g.stars==0 and g.bugs.size()==7,"upgrade persists next night")
	g.start_night(true)
	g._unhandled_input(q)
	check(g.weapon==1 and g.owned==0,"practice borrows swatter without unlocking it")
	g.make_noise(200)
	g.tick_night(200)
	check(g.bugs.size()==1 and not g.done and g.warning==0 and g.remaining==90,"practice excludes timer and parents")
	var insect = g.bugs[0]
	var camera: Camera3D = g.room.camera
	var click := InputEventMouseButton.new()
	click.button_index = MOUSE_BUTTON_LEFT
	click.pressed = true
	insect.position = camera.to_global(Vector3(0,0,-1.5))
	g._unhandled_input(click)
	camera.rotation.y += PI
	for i in 31:
		g._physics_process(1.0/60)
	check(g.bugs.size()==1 and not g.hit and not g.impact,"turning away during windup misses")
	camera.rotation.y -= PI
	insect.position = camera.to_global(Vector3(0.4,0.04,-1.45))
	insect.mode = insect.Mode.REST
	insect.velocity = Vector3.ZERO
	insect.timer = 2
	g.quiet_chance = 0
	g._unhandled_input(click)
	for i in 9:
		g._physics_process(1.0/60)
	check(g.hit and g.burst>0 and insect.mode==insect.Mode.STUN,"sweep catches off-center insect and stuns")
	check(insect.voice.volume_db <= -79,"stun silences wings")
	for i in 180:
		g._physics_process(1.0/60)
	check(insect.mode!=insect.Mode.STUN and insect.position.y>0.2 and g.burst==0,"stunned insect recovers and shake ends")
	insect.roam()
	insect.velocity = Vector3.ZERO
	insect.position = camera.to_global(Vector3(0,0.65,-1.2))
	g.sweep_contact(0.55,-0.36)
	check(insect.reaction>0 and insect.mode!=insect.Mode.FLEE,"near miss gives a reaction window")
	for i in 32:
		insect.fly(1.0/60,camera,true)
		if insect.mode==insect.Mode.FLEE:
			break
	check(insect.mode==insect.Mode.FLEE,"near miss triggers escape")
	insect.mode = insect.Mode.LAND
	insect.goal = Vector3(5.72,1.6,1.2)
	insect.position = insect.goal
	insect.fly(0.016,camera,false)
	check(insect.mode==insect.Mode.REST and insect.voice.volume_db < -79,"landing silences wings")
	insect.position = camera.to_global(Vector3(0,0,-1.2))
	g.quiet_chance = 1
	g.sweep_contact(0.55,-0.36)
	check(g.bugs.is_empty(),"lethal sweep removes insect")
	g.tick_night(1.5)
	check(g.bugs.size()==1,"single mosquito respawns")
	g.start_night()
	check(g.weapon==0 and g.owned==0,"practice equipment stays in practice")
	g.done = true
	g.stars = 3
	key.keycode = KEY_3
	g._unhandled_input(key)
	check(g.owned==0 and g.stars==3,"racket requires swatter")
	click.position = Vector2(650,330)
	g._unhandled_input(click)
	check(g.weapon==1 and g.owned==1 and g.stars==2,"click buys and equips swatter")
	g._unhandled_input(click)
	check(g.stars==2,"owned items are never charged twice")
	g.stars = 1
	g._unhandled_input(key)
	check(g.weapon==1 and g.stars==1,"insufficient funds leave balance unchanged")
	g.stars = 2
	g._unhandled_input(key)
	check(g.weapon==2 and g.owned==2 and g.stars==0,"keyboard buys racket for two stars")
	click.position = Vector2(915,592)
	g._unhandled_input(click)
	check(g.weapon==2 and not g.done and g.night==3,"next night keeps equipped purchase")
	g._unhandled_input(q)
	check(g.weapon==0,"cycle back to bare hands")
	g.start_night(true)
	g.clap_chance = 1.0
	g.muted = true
	var fly = g.bugs[0]
	fly.position = camera.to_global(Vector3(0,0,-1.45))
	check(not g.in_reach(fly),"hands have shorter reach")
	fly.position = camera.to_global(Vector3(0,0,-1))
	fly.mode = fly.Mode.REST
	fly.timer = 2
	g._unhandled_input(click)
	for i in 10:
		g._physics_process(1.0/60)
	check(g.bugs.is_empty() and g.hit,"clap connects at close range")
	g.start_night(true)
	g.weapon = g.Weapon.ELECTRIC
	g.loud_chance = 1.0
	g._unhandled_input(click)
	for i in 36:
		g._physics_process(1.0/60)
	check(g.charging,"racket remains live after swing")
	if g.bugs.is_empty():
		g.tick_night(1.5)
	g.bugs[0].position = camera.to_global(Vector3(0,0,-1.3))
	g._physics_process(1.0/60)
	check(g.bugs.is_empty(),"held racket zaps incoming mosquito")
	click.pressed = false
	g._unhandled_input(click)
	check(not g.charging,"release disconnects racket")
	g.swats.contact.stop()
	g.swats.whoosh.stop()
	for other in g.bugs:
		other.voice.stop()
	await create_timer(0.45).timeout
	quit(failures)
