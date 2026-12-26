extends Node3D

const Room = preload("room.gd")
const HUD = preload("hud.gd")
@export var night_seconds := 90.0
@export var wake_radius := 1.5
@export var sleep_seconds := 10.0
@export var starting_count := 6
@export var base_tolerance := 1
enum Weapon { HANDS, SWATTER, ELECTRIC }
const NAMES := ["Bare hands","Swatter","Electric racket"]
const PRICES := [0,1,2]
const REACH := [1.18,2.15,2.15]
const NOISE := [0,13,41]
var weapon := Weapon.HANDS
var owned := Weapon.HANDS
var charging := false
var shop := preload("../ui/shop.gd").new()
@export var clap_chance := 0.40
@export var quiet_chance := 0.65
@export var loud_chance := 0.95
var room := Room.new()
var hud := HUD.new()
const Insect = preload("../mosquito/mosquito.gd")
var bugs: Array[Insect] = []
const WINGS: Array[AudioStreamWAV] = [
	preload("res://assets/audio/A1-Enhanced.wav"),
	preload("res://assets/audio/A2-Enhanced.wav"),
	preload("res://assets/audio/A3-Enhanced.wav"),
	preload("res://assets/audio/B1-Enhanced.wav"),
	preload("res://assets/audio/B2-Enhanced.wav"),
	preload("res://assets/audio/B3-Enhanced.wav")
]
var ambience := preload("res://src/audio/ambience.gd").new()
var swats := preload("res://src/audio/swats.gd").new()
var practice := false
var respawn := 0.0
var burst := 0.0
var contact_point := Vector2.ZERO
var survived := false
@export var shake_strength := 1.0
var paused := false
@export var sensitivity := 0.0025
var waiting := true
var night := 1
var stars := 0
var upgrade := 0
var remaining := 0.0
var slept := 0.0
var time_in_bed := 0.0
var sleeping := false
var done := false
var won := false
var noise := 0.0
var warning := 0.0
var fan_on := false

var target: Node3D
var swing := 0.0
var previous_sweep := 0.0
var impact := false
var hit := false
var vertical := 0.0
var crawling := false
var climbing := false
var message := ""
var notice := 0.0
var caught := 0
var grounded := false
const FINAL_CHECK := 5.0
var muted := false
var inspector: Node2D
var still_time := 0.0
var visitors := 0
var approach_delay := 0.0

func _ready() -> void:
	add_child(room)
	hud.game = self
	add_child(hud)
	shop.game = self
	add_child(shop)
	add_child(swats)
	add_child(ambience)
	start_night()
	waiting = true

func spawn_bug(pos: Vector3, delay: float) -> void:
	var bug := room.mosquito()
	bug.position = pos
	var rng := swats.audio_rng
	var sample := WINGS[rng.randi_range(0,WINGS.size()-1)]
	bug.pitch = rng.randf_range(0.94,1.06)
	bug.wing_trim_db = rng.randf_range(-1.5,1.5)
	bug.wing_offset = rng.randf()*sample.get_length()
	bug.setup(sample,delay)
	bugs.append(bug)

func start_night(single := false) -> void:
	still_time = 0
	visitors = 0
	approach_delay = 0
	if inspector:
		inspector.reset()
	if practice or single:
		weapon = Weapon.HANDS
	ambience.stop_all()
	swats.stop_all()
	swats.last_beat = -1
	practice = single
	shop.hide()
	respawn = 0
	burst = 0
	hit = false
	waiting = false
	for bug in bugs:
		bug.queue_free()
	bugs.clear()
	if practice:
		spawn_bug(Vector3(-0.68,1.14,1.1),1.4)
	else:
		for i in starting_count + mini(night-1, 3):
			var start := Vector3(-3.8+3.6*(i%3),1.25,-2.6+2.5*floori(i/3.0))
			if i%3 == 0:
				start.y = 2.15
			spawn_bug(start,1.0+i*0.65)
	room.door_light.visible = false
	room.kid.position = Vector3(0,0,2.8)
	room.camera.rotation = Vector3(-0.08,0.38,0)
	paused = false
	room.kid.scale = Vector3.ONE
	room.arm.rotation = Vector3.ZERO
	remaining = night_seconds
	noise = 0
	warning = 0
	caught = 0
	grounded = false
	slept = 0
	sleeping = false
	done = false
	won = false
	fan_on = false
	charging = false
	vertical = 0
	swing = 0
	impact = false
	target = null
	climbing = false
	crawling = false
	notice = 0
	view()

func buy_or_equip(item: int) -> void:
	if not done or practice or item < 0 or item >= NAMES.size():
		return
	if item > owned:
		if item != owned+1 or stars < PRICES[item]:
			return
		stars -= PRICES[item]
		owned = item
	weapon = item
	shop.queue_redraw()

func tolerance() -> int:
	return base_tolerance + upgrade + int(fan_on)

func nearby_buzzers() -> int:
	var count := 0
	for bug in bugs:
		if bug.is_buzzing() and bug.position.distance_squared_to(room.camera.position) <= wake_radius * wake_radius:
			count += 1
	return count

func say(line: String) -> void:
	message = line
	notice = 1.8

func near_bed() -> bool:
	var p := room.kid.position
	return absf(p.x+4) < 2.35 and absf(p.z) < 2.95

func make_noise(amount: float) -> void:
	if practice or warning > 0 or remaining <= FINAL_CHECK:
		return
	noise = minf(100,noise+amount)
	if noise >= 100:
		warning = 5

func bedtime() -> void:
	if not near_bed():
		say("Get closer to the turquoise bed")
		return
	if not muted:
		ambience.rustle()
	sleeping = true
	time_in_bed = 0
	charging = false
	slept = 0
	room.kid.position = Vector3(-4,1.03,-0.55)
	position_eyes()
	room.camera.rotation = Vector3(0.12,-1.18,0)
	room.arm.rotation = Vector3.ZERO
	room.kid.rotation.y = 0
	vertical = 0
	climbing = false
	swing = 0
	impact = false
	notice = 0

func wake() -> void:
	if not muted:
		ambience.rustle()
	sleeping = false
	slept = 0
	room.kid.position = Vector3(-4,1,0)

func final_check() -> bool:
	return not practice and not done and warning <= 0 and remaining <= FINAL_CHECK

func tick_night(dt: float) -> void:
	if done:
		return
	if practice:
		if bugs.is_empty():
			respawn -= dt
			if respawn <= 0:
				spawn_bug(Vector3(0,1.8,0),0.8)
		return
	dt = minf(dt,remaining)
	remaining = maxf(0,remaining-dt)
	noise = maxf(0,noise-dt*9)
	var caught_this_tick := false
	if warning > 0:
		warning = maxf(0,warning-dt)
		if warning <= 0:
			noise = 0
			if sleeping:
				say("They think you're asleep!")
			else:
				caught += 1
				caught_this_tick = true
				remaining = maxf(0,remaining-8)
				say("Caught awake!   -8 seconds")
	if sleeping:
		time_in_bed += dt
		var disturbed := nearby_buzzers() > tolerance()
		slept = 0.0 if disturbed else slept + dt
		if disturbed and time_in_bed >= 1.5 and warning <= 0:
			wake()
			say("Bzzzz!   Still too loud to sleep")
		elif slept >= sleep_seconds and not disturbed:
			won = true
			stars += 1
			done = true
	if remaining <= 0 and not won:
		grounded = not sleeping
		if grounded and not caught_this_tick:
			caught += 1
		done = true
	if done:
		shop.show()
		shop.queue_redraw()
		for insect in bugs:
			insect.voice.stop()

func in_reach(bug: Node3D) -> bool:
	return is_instance_valid(bug) and room.camera.global_position.distance_to(bug.position) <= REACH[weapon]

func strike(bug: Insect, roll: float) -> void:
	hit = false
	if not in_reach(bug):
		say("Missed!   Move closer")
		return
	hit = true
	burst = 0.16
	contact_point = room.camera.unproject_position(bug.position)
	var chance := clap_chance if weapon == Weapon.HANDS else (loud_chance if weapon == Weapon.ELECTRIC else quiet_chance)
	survived = roll >= chance
	if not muted:
		swats.play_hit(weapon)
	if survived:
		bug.stun(-room.camera.basis.z)
		say("Down... but still moving")
		return
	bugs.erase(bug)
	bug.voice.stop()
	bug.queue_free()
	target = null
	respawn = 1.4
	say("Got it!")

# Sweep the racket from right to left, expanding the arc with depth.
func sweep_contact(from: float, to: float) -> void:
	var victim: Insect
	var best := INF
	for bug in bugs:
		var p := room.camera.to_local(bug.position)
		if p.z >= -0.025 or not in_reach(bug):
			continue
		var z := -p.z
		var x := clampf(p.x,to*z,from*z)
		var distance := Vector2(p.x-x,p.y+0.14*x).length()
		if distance < 0.21+0.07*z and distance < best:
			best = distance
			victim = bug
	if victim:
		strike(victim,randf())
		impact = false
	elif to <= -0.36 or weapon == Weapon.HANDS:
		impact = false
		for bug in bugs:
			var p := room.camera.to_local(bug.position)
			if p.z < 0 and p.length()<REACH[weapon]+0.55 and Vector2(p.x,p.y).length()<1.3:
				var depth := minf(-p.z,REACH[weapon])
				bug.alert(room.camera.to_global(Vector3(0,0,-depth)),"Missed swing")
		say("Missed!")

func position_eyes() -> void:
	room.camera.position = room.kid.position + Vector3.UP*(0.38 if sleeping else (0.62 if crawling else 1.28))

func view() -> void:
	position_eyes()
	pose()

func pose() -> void:
	room.arm.visible = not sleeping and weapon != Weapon.HANDS
	room.swatter.visible = weapon == Weapon.SWATTER
	room.racket.visible = weapon == Weapon.ELECTRIC
	for i in 2:
		var palm: Node3D = room.palms[i]
		palm.visible = not sleeping and weapon == Weapon.HANDS
		if palm.visible:
			var side := -1.0 if i==0 else 1.0
			var clap := smoothstep(0.0,0.12,0.46-swing)*smoothstep(0.12,0.295,swing)
			palm.position = Vector3(side*lerpf(0.189,0.018,clap),lerpf(-0.103,0.0,clap),-0.28-0.045*clap)
			palm.rotation = Vector3(lerpf(-0.32,-0.14,clap),side*lerpf(0.52,1.57,clap),side*0.19*(1-clap))
			palm.scale = Vector3(side,1,1)*0.153
	var kick := burst/0.16
	room.camera.h_offset = shake_strength*0.018*kick*sin(burst*136)
	room.camera.v_offset = shake_strength*0.012*kick*cos(burst*103)
	var sweep := 0.0
	if swing > 0.38:
		sweep = -0.22
	elif swing > 0.30:
		sweep = lerpf(-0.22,1.48,(0.38-swing)/0.08)
	elif swing > 0:
		sweep = 1.48*smoothstep(0.0,0.3,swing)
	if charging and swing <= 0.30:
		sweep = 1.0
	room.arm.position = Vector3(0.53,-0.075,-0.72).lerp(Vector3(0,0,-0.92),sweep)*0.40
	room.arm.rotation.z = 0.25-sweep*0.4

func pause_play(value: bool) -> void:
	paused = value
	charging = false
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE if value else Input.MOUSE_MODE_CAPTURED
	for bug in bugs:
		bug.voice.stream_paused = value
	swats.pause_all(value)
	ambience.pause_all(value)
	hud.queue_redraw()

func _notification(what: int) -> void:
	if what == NOTIFICATION_APPLICATION_FOCUS_OUT and not waiting and not done and is_inside_tree():
		pause_play(true)

func _unhandled_input(event: InputEvent) -> void:
	if OS.is_debug_build() and event is InputEventKey and event.pressed and not event.echo and not (waiting or done or paused):
		if event.keycode == KEY_F1:
			if not inspector:
				inspector = load("res://tools/flight_debug.gd").new()
				add_child(inspector)
			else:
				inspector.reset(false)
				inspector.visible = not inspector.visible
			return
		if inspector and inspector.visible and inspector.handle(event.keycode):
			return
	if done:
		shop.handle(event)
		return
	if event is InputEventMouseButton and event.button_index==MOUSE_BUTTON_LEFT and not event.pressed:
		charging = false
	if not waiting and not done:
		if event.is_action_pressed("ui_cancel"):
			pause_play(not paused)
			return
		if paused:
			return
		if event is InputEventMouseMotion:
			room.camera.rotation.y -= event.screen_relative.x*sensitivity
			room.camera.rotation.x = clampf(room.camera.rotation.x-event.screen_relative.y*sensitivity,-1.53,1.53)
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_M:
			muted = not muted
			if muted:
				swats.stop_all()
				ambience.stop_all()
				for bug in bugs:
					bug.voice.volume_db = -80
		if waiting:
			if event.keycode in [KEY_ENTER,KEY_P]:
				start_night(event.keycode == KEY_P)
				pause_play(false)
			return
		if event.keycode == KEY_H:
			shake_strength = 0.0 if shake_strength > 0 else 1.0
			say("Shake off" if shake_strength == 0 else "Shake on")
		if event.keycode == KEY_P and practice:
			start_night()
			return
		if event.keycode == KEY_E and not practice:
			if sleeping:
				wake()
			else:
				bedtime()
		elif not sleeping:
			match event.keycode:
				KEY_Q:
					if swing <= 0 and not charging:
						weapon = (weapon+1) % (NAMES.size() if practice else owned+1)
						say(NAMES[weapon] if practice or owned>0 else "Buy a swatter after a good night")
				KEY_F:
					fan_on = not fan_on
					if not muted:
						swats.button.play()
					make_noise(16)
				KEY_SPACE:
					if vertical == 0 and not crawling and not climbing:
						vertical = 6.5
				KEY_C:
					if near_bed() and room.kid.position.y < 0.1:
						climbing = true
						if not muted:
							ambience.rustle()
						vertical = 0
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if not waiting and not done and not sleeping and swing <= 0 and not climbing:
			pick()
			charging = weapon == Weapon.ELECTRIC
			swing = 0.46
			previous_sweep = 0.55
			if not muted:
				swats.swing(weapon == Weapon.HANDS)
			impact = true
			hit = false
			make_noise(NOISE[weapon])

func zap_active() -> bool:
	return charging and swing <= 0.30 and not impact

func pick() -> void:
	target = null
	var best := INF
	var held_zap := zap_active()
	for bug in bugs:
		if held_zap and (not bug.is_buzzing() or not in_reach(bug)):
			continue
		var local := room.camera.to_local(bug.position)
		if local.z >= -0.025:
			continue
		var radial := Vector2(local.x,local.y).length()
		var radius := 0.14 - local.z*0.065
		if radial <= radius and radial/radius < best:
			best = radial/radius
			target = bug

func move_kid(dt: float) -> void:
	var p := room.kid.position
	crawling = Input.is_key_pressed(KEY_SHIFT) and not climbing
	if climbing:
		if p.y < 1.0:
			p.y = minf(1.0,p.y+dt*3)
		else:
			p = p.move_toward(Vector3(-4,1,0),dt*4)
		climbing = p.y < 1.0 or absf(p.x+4)>1.25 or absf(p.z)>1.9
		room.kid.position = p
		return
	var axis := Vector2(float(Input.is_key_pressed(KEY_D))-float(Input.is_key_pressed(KEY_A)),float(Input.is_key_pressed(KEY_S))-float(Input.is_key_pressed(KEY_W))).normalized()
	var direction := Vector3(axis.x,0,axis.y).rotated(Vector3.UP,room.camera.rotation.y)
	var next := p+direction*dt*(1.9 if crawling else 4.8)
	next.x = clampf(next.x,-5.5,5.5)
	next.z = clampf(next.z,-3.72,4)
	var bed := absf(next.x+4)<1.55 and absf(next.z)<2.16
	if bed and p.y < 0.99:
		if absf(p.x+4)>=1.55:
			next.x = p.x
		else:
			next.z = p.z
		bed = false
	var floor_y := 1.0 if bed else 0.0
	vertical -= 16*dt
	next.y = maxf(floor_y,minf(2.18,p.y+vertical*dt))
	if next.y <= floor_y:
		if not muted and not crawling:
			if bed and vertical < -3:
				ambience.rustle()
			elif not bed:
				ambience.walk(p.distance_to(Vector3(next.x,p.y,next.z)),vertical < -3)
		if vertical < -3:
			make_noise(23)
		vertical = 0
		if not crawling and axis != Vector2.ZERO:
			make_noise(12*dt)
	room.kid.position = next

func update_flight(dt: float, movement: Vector3) -> void:
	approach_delay = maxf(0,approach_delay-dt)
	var first_side := 0.0
	if visitors > 0:
		for bug in bugs:
			if bug.mode == Insect.Mode.APPROACH or bug.mode == Insect.Mode.PASS:
				first_side = bug.side
				break
	# Count starts until both visitors leave. A retreat or kill cannot open
	# a revolving slot while the other insect is still making its pass.
	if first_side == 0 and visitors > 0:
		visitors = 0
		approach_delay = randf_range(1.2,2.4)
	for bug in bugs:
		var roaming := bug.mode == Insect.Mode.ROAM
		var allowed := practice or (visitors < 2 and approach_delay <= 0)
		bug.fly(dt,room.camera,muted,movement,still_time,allowed,-first_side)
		if not practice and roaming and (bug.mode == Insect.Mode.APPROACH or bug.mode == Insect.Mode.PASS):
			visitors += 1
			approach_delay = 0.65
	mix_wings()

const CLOSE_SQ := 0.8*0.8
const DISTANT_SQ := 1.5*1.5
const BACKGROUND_POWER := 0.004

func mix_wings() -> void:
	# Each flyer has just written its unmodified level. Estimate the combined
	# power of uncorrelated background loops before applying the fan.
	var power := 0.0
	for bug in bugs:
		var distance_sq := bug.position.distance_squared_to(room.camera.position)
		if distance_sq > CLOSE_SQ:
			var amplitude := bug.voice.volume_linear
			power += amplitude*amplitude*smoothstep(CLOSE_SQ,DISTANT_SQ,distance_sq)
		if fan_on:
			bug.voice.volume_db -= 6
	if power <= BACKGROUND_POWER:
		return
	var reduction := linear_to_db(sqrt(BACKGROUND_POWER/power))
	for bug in bugs:
		var distance_sq := bug.position.distance_squared_to(room.camera.position)
		bug.voice.volume_db += reduction*smoothstep(CLOSE_SQ,DISTANT_SQ,distance_sq)

func _physics_process(dt: float) -> void:
	if paused:
		return
	if done or waiting:
		hud.queue_redraw()
		return
	if inspector and inspector.visible and not inspector.advance():
		return
	notice -= dt
	var previous_position := room.kid.position
	if not sleeping:
		move_kid(dt)
	var movement := (room.kid.position-previous_position)/dt
	if sleeping or movement.length_squared()>0.001 or swing>0 or charging:
		still_time = 0
	else:
		still_time += dt
	room.door_light.visible = warning > 0 or final_check()
	if not muted:
		ambience.tick(dt,fan_on,room.door_light.visible)
	swats.approach(remaining if final_check() else warning,muted)
	if fan_on:
		room.fan.rotate_z(dt*9)
	position_eyes()
	burst = maxf(0,burst-dt)
	update_flight(dt,movement)
	if not sleeping and burst <= 0.12:
		swing = maxf(0,swing-dt)
		if weapon == Weapon.HANDS and impact and swing <= 0.34:
			sweep_contact(0.0,0.0)
		elif weapon != Weapon.HANDS and impact and swing <= 0.38:
			var edge := maxf(-0.36,0.55-(0.38-swing)*11.375)
			sweep_contact(previous_sweep,edge)
			previous_sweep = edge
	# Resolve the last physical segment before selecting a sustained zap target.
	pick()
	if not sleeping and burst <= 0.12 and zap_active():
		make_noise(18*dt)
		if is_instance_valid(target):
			strike(target,randf())
			make_noise(25)
	tick_night(dt)
	pose()
	if inspector and inspector.visible:
		inspector.record()
	if done:
		ambience.stop_all()
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	hud.queue_redraw()
