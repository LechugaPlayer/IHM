extends Node2D

const Bug = preload("res://src/game/mosquito/mosquito.gd")
const COLORS := [Color("83efcb"), Color("ffcf78"), Color("ff8978"), Color("ff984c"),
	Color("cdabff"), Color.WHITE, Color("aab7cd")]
const SEED := 426
const FIELDS := [&"aggression",&"boldness",&"persistence",&"rest_preference",&"altitude",&"fear",&"fatigue"]
const LABELS := ["Aggression","Boldness","Persistence","Rest preference","Altitude","Fear","Fatigue"]
const PRESETS := ["Ordinary","The Asshole","Coward","Stalker","Lazy One","Acrobat"]
const VALUES := [
	[50,50,50,50,50], [95,90,95,10,50], [35,10,15,80,85],
	[40,20,95,30,40], [15,60,20,95,20], [80,55,65,20,95]
]
var field := 0
var preset := -1
var tags: Array[Rect2] = []
@onready var game: Node3D = get_parent()
var selected: Bug
var detail := true
var trails := false
var trail := PackedVector3Array()
var frozen := false
var slow := false
var step := false
var ticks := 0
var seeded := false
var free_flight := false
var previous := -1
var transition := "Observing"

enum Listen { ALL, SOLO, MUTE }
var listen := Listen.ALL
var closest := INF
var closest_side := ""

func apply_listen() -> void:
	for bug in game.bugs:
		var suppress: bool = (listen == Listen.SOLO and bug != selected) or (listen == Listen.MUTE and bug == selected)
		var voice: AudioStreamPlayer3D = bug.voice
		if suppress and not voice.has_meta(&"debug_cap"):
			voice.set_meta(&"debug_cap",voice.max_db)
			voice.max_db = -80
		elif not suppress and voice.has_meta(&"debug_cap"):
			voice.max_db = voice.get_meta(&"debug_cap")
			voice.remove_meta(&"debug_cap")

func reset(new_round := true) -> void:
	free_flight = false
	if game.practice and game.bugs.size():
		game.bugs[0].free_flight = false
	frozen = false
	slow = false
	step = false
	if new_round and seeded:
		randomize()
		seeded = false
	select_bug(null)
	queue_redraw()

func select_bug(bug: Bug) -> void:
	if bug == null:
		listen = Listen.ALL
	selected = bug
	closest = INF
	apply_listen()
	preset = -1
	previous = -1
	transition = "Observing"
	trail.clear()

func handle(key: Key) -> bool:
	match key:
		KEY_J, KEY_K:
			if is_instance_valid(selected):
				var target := Listen.SOLO if key == KEY_J else Listen.MUTE
				listen = Listen.ALL if listen == target else target
				apply_listen()
		KEY_L: closest = INF
		KEY_F2: detail = not detail
		KEY_F3:
			if game.bugs.size():
				select_bug(game.bugs[(game.bugs.find(selected)+1) % game.bugs.size()])
		KEY_F4:
			trails = not trails
			trail.clear()
		KEY_F5, KEY_F6:
			if game.practice:
				var observe := not free_flight if key == KEY_F6 else free_flight
				seeded = false
				seed(SEED)
				game.start_night(true)
				seeded = true
				free_flight = observe
				game.bugs[0].free_flight = observe
		KEY_F7: slow = not slow
		KEY_F8:
			frozen = not frozen
			step = false
		KEY_F9: step = frozen
		KEY_F10, KEY_UP, KEY_DOWN, KEY_LEFT, KEY_RIGHT:
			if not detail or not is_instance_valid(selected):
				return false
			if key == KEY_F10:
				preset = (preset+1)%PRESETS.size()
				for i in 5:
					selected.set(FIELDS[i],VALUES[preset][i]/100.0)
				selected.set_meta(&"debug_personality",PRESETS[preset])
			elif key == KEY_UP or key == KEY_DOWN:
				field = posmod(field+(1 if key == KEY_DOWN else -1),FIELDS.size())
			else:
				var value: float = selected.get(FIELDS[field])
				selected.set(FIELDS[field],clampf(value+(0.05 if key == KEY_RIGHT else -0.05),0,1))
				if field < 5:
					preset = -1
					selected.remove_meta(&"debug_personality")
		_: return false
	queue_redraw()
	return true

func advance() -> bool:
	if frozen:
		var run := step
		step = false
		return run
	ticks += 1
	return not slow or ticks % 4 == 0

func record() -> void:
	queue_redraw()
	if free_flight and game.bugs.size():
		game.bugs[0].free_flight = true
	if game.done or game.bugs.is_empty():
		select_bug(null)
		return
	if not is_instance_valid(selected) or not game.bugs.has(selected):
		select_bug(game.bugs[0])
	if listen != Listen.ALL:
		apply_listen()
	if selected.is_buzzing():
		var cam: Camera3D = game.room.camera
		var offset := selected.position-cam.position
		var distance := offset.length()
		if distance < closest:
			closest = distance
			var side := offset.dot(cam.basis.x)
			closest_side = "center" if absf(side)<0.01 else ("left" if side<0 else "right")
	if previous != selected.mode:
		if previous >= 0:
			transition = "%s to %s" % [Bug.Mode.keys()[previous],Bug.Mode.keys()[selected.mode]]
			if selected.mode == Bug.Mode.FLEE:
				transition = selected.trigger
			elif selected.mode == Bug.Mode.STUN:
				transition = "Survived contact"
		previous = selected.mode
	if trails:
		if trail.size() >= 90:
			trail.remove_at(0)
		trail.append(selected.position)

func label(pos: Vector2, line: String, color := Color.WHITE) -> void:
	draw_string(ThemeDB.fallback_font,pos,line,HORIZONTAL_ALIGNMENT_LEFT,-1,16,color)

func personality(bug: Bug) -> String:
	if bug.has_meta(&"debug_personality"):
		return bug.get_meta(&"debug_personality")
	# Only the five stable traits describe personality. Fear and fatigue vary during a hunt.
	var traits := [bug.aggression,bug.boldness,bug.persistence,bug.rest_preference,bug.altitude]
	var best := INF
	var closest := 0
	for i in VALUES.size():
		var distance := 0.0
		for j in traits.size():
			var difference: float = traits[j]-VALUES[i][j]/100.0
			distance += difference*difference
		if distance < best:
			best = distance
			closest = i
	var name_tag: String = ("" if is_zero_approx(best) else "~")+PRESETS[closest]
	bug.set_meta(&"debug_personality",name_tag)
	return name_tag

func _draw() -> void:
	if game.done or game.waiting:
		return
	var cam: Camera3D = game.room.camera
	if not is_instance_valid(selected) and game.bugs.size():
		select_bug(game.bugs[0])
	for i in range(1,trail.size()):
		if cam.is_position_in_frustum(trail[i-1]) and cam.is_position_in_frustum(trail[i]):
			draw_line(cam.unproject_position(trail[i-1]),cam.unproject_position(trail[i]),Color.SKY_BLUE,2)
	var modes := Bug.Mode.keys()
	tags.clear()
	for i in game.bugs.size():
		var bug: Bug = game.bugs[i]
		if not cam.is_position_in_frustum(bug.position):
			continue
		var p := cam.unproject_position(bug.position)
		var color: Color = COLORS[bug.mode]
		if selected == bug and bug.is_buzzing():
			var tip := bug.position+bug.velocity*0.22
			if cam.is_position_in_frustum(tip):
				var v := cam.unproject_position(tip)
				draw_line(p,v,Color.WHITE,2)
				draw_circle(v,3,Color.WHITE)
		if bug.is_buzzing() and not cam.is_position_behind(bug.goal):
			var end := cam.unproject_position(bug.goal)
			draw_line(p,end,Color(color,0.65),1.5)
			draw_circle(end,5,color,false,2)
		draw_arc(p,19 if selected==bug else 12,0,TAU,32,color,2)
		var box := Rect2(clampf(p.x-72,0,1136),p.y-78,144,46)
		if detail:
			box.position.x = clampf(box.position.x,320,804)
		elif box.position.y<184:
			box.position.x = maxf(320,box.position.x)
		for attempt in tags.size()+1:
			if box.position.y<70:
				box.position.y = maxf(70,p.y+30)
			var overlaps := false
			for other in tags:
				if box.intersects(other):
					overlaps = true
					break
			if not overlaps:
				break
			box.position.y += 49 if box.position.y>p.y else -49
		tags.append(box)
		var tag := box.position
		draw_line(p,box.get_center(),Color(color,0.65),1.0)
		draw_rect(box,Color("12213bef"))
		draw_string(ThemeDB.fallback_font,tag+Vector2(0,19),personality(bug),HORIZONTAL_ALIGNMENT_CENTER,144,17,Color.WHITE)
		draw_string(ThemeDB.fallback_font,tag+Vector2(0,39),"#%d  %s" % [i+1,modes[bug.mode]],HORIZONTAL_ALIGNMENT_CENTER,144,14,color)
	draw_rect(Rect2(16,80,300,104),Color("12213bef"))
	label(Vector2(30,104),"FLIGHT   /   "+("Frozen" if frozen else ("0.25x" if slow else "Live")),Color.SKY_BLUE)
	label(Vector2(30,127),"F1 Hide    F2 Details    F3 Next")
	label(Vector2(30,149),"F4 Trail    F7 Slow    F8 Freeze")
	label(Vector2(30,171),"F9 Step"+("    F5 Practice seed 426" if game.practice else ""))
	if not detail or not is_instance_valid(selected):
		return
	var b := selected
	draw_rect(Rect2(16,191,300,251),Color("12213bef"))
	label(Vector2(30,217),"#%d   %s    %.2f s left" % [game.bugs.find(b)+1,modes[b.mode],b.timer],COLORS[b.mode])
	label(Vector2(30,242),"Last   "+transition)
	label(Vector2(30,267),"Speed %.2f m/s    Range %.2f m" % [b.velocity.length(),cam.position.distance_to(b.position)])
	label(Vector2(30,292),"Goal   "+(str(b.goal.snappedf(0.01)) if b.is_buzzing() else "None"))
	label(Vector2(30,317),("Seed 426" if seeded else "Random start")+"    "+("In view" if cam.is_position_in_frustum(b.position) else "Off screen"))
	var motion: String = modes[b.mode]
	var duration := b.timer
	if b.mode == Bug.Mode.ROAM:
		motion = Bug.Move.keys()[b.maneuver]
		duration = b.commitment
	elif b.mode == Bug.Mode.APPROACH:
		duration = 0
	var info := "%s   /   %.2f s" % [motion,duration]
	if b.mode == Bug.Mode.APPROACH:
		info = "Bait hover  %.2f s" % b.hesitation if b.hesitation>0 else "Approaching"
	elif b.mode == Bug.Mode.LAND:
		info = "Braking toward wall"
	if b.reaction>0:
		info = "%s   %.2f s" % [b.trigger,b.reaction]
	label(Vector2(30,348),info,Color.SKY_BLUE)
	label(Vector2(30,374),"Acceleration   %.1f m/s²" % b.acceleration.length())
	if game.practice:
		label(Vector2(30,403),"F6   Free flight   "+("ON" if free_flight else "OFF"),Color.SKY_BLUE)
	else:
		var active := 0
		for insect in game.bugs:
			if insect.mode == Bug.Mode.APPROACH or insect.mode == Bug.Mode.PASS:
				active += 1
		var status := "Open"
		if game.visitors == 2:
			status = "Waiting for exits"
		elif game.approach_delay>0:
			status = "Wait %.1f s" % game.approach_delay
		label(Vector2(30,403),"Visitors %d/2   %s" % [active,status],Color.SKY_BLUE)
	label(Vector2(30,427),"Still %.1f s   %s" % [game.still_time,"Bait ready" if game.still_time>=2 and not b.free_flight and b.fear<0.2 else ""])
	var voices := 0
	for bug in game.bugs:
		if bug.voice.playing and not bug.voice.stream_paused and minf(bug.voice.volume_db,bug.voice.max_db)>-80:
			voices += 1
	var voice := b.voice
	var peak := "%.2f m %s" % [closest,closest_side] if closest < INF else "waiting"
	draw_rect(Rect2(16,450,300,139),Color("12213bef"))
	label(Vector2(30,474),"WINGS   %s    %d active" % [Listen.keys()[listen],voices],Color.SKY_BLUE)
	label(Vector2(30,499),"Closest   "+peak)
	label(Vector2(30,524),"%s   %.2fx   %.1f dB" % [voice.stream.resource_path.get_file(),voice.pitch_scale,minf(voice.volume_db,voice.max_db)])
	label(Vector2(30,549),"J Solo    K Mute    L Reset closest")
	label(Vector2(30,574),"Listener distance   %.2f m" % cam.position.distance_to(b.position))
	draw_rect(Rect2(952,80,312,313),Color("12213bef"))
	label(Vector2(966,106),"#%d   /   %s" % [game.bugs.find(b)+1,personality(b)],Color.SKY_BLUE)
	for i in FIELDS.size():
		var value: float = b.get(FIELDS[i])
		var y := 137+i*27+(10 if i>=5 else 0)
		var tint := Color("ffcf78") if i==field else (Color("ff8978") if i>=5 else Color("83efcb"))
		label(Vector2(966,y),("> " if i==field else "  ")+LABELS[i],tint)
		draw_rect(Rect2(1114,y-10,80,8),Color("394467"))
		draw_rect(Rect2(1114,y-10,80*value,8),tint)
		label(Vector2(1204,y),"%d%%" % roundi(value*100),tint)
	label(Vector2(966,352),"Up / Down select    Left / Right edit")
	label(Vector2(966,377),"F10   Next personality preset",Color.SKY_BLUE)
