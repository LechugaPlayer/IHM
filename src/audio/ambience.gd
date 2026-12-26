extends Node

const BARKS := [preload("res://assets/audio/room/bark0.ogg"), preload("res://assets/audio/room/bark1.ogg"), preload("res://assets/audio/room/bark2.ogg")]
const TALK := [preload("res://assets/audio/room/voices0.ogg"), preload("res://assets/audio/room/voices1.ogg"), preload("res://assets/audio/room/voices2.ogg")]
const FEET := [preload("res://assets/audio/room/foot0.ogg"), preload("res://assets/audio/room/foot1.ogg"), preload("res://assets/audio/room/foot2.ogg"), preload("res://assets/audio/room/foot3.ogg")]
const SHEETS := preload("res://assets/audio/room/sheets.ogg")
const ENGINE := preload("res://assets/audio/room/engine.ogg")
const WINDOW := Vector3(-2,2.25,-4.4)
const DOOR := Vector3(4,1.4,-4.2)

var rng := RandomNumberGenerator.new()
var room := AudioStreamPlayer.new()
var fabric := AudioStreamPlayer.new()
var feet := AudioStreamPlayer.new()
var cicadas := AudioStreamPlayer3D.new()
var crickets := AudioStreamPlayer3D.new()
var news := AudioStreamPlayer3D.new()
var talk := AudioStreamPlayer3D.new()
var street := AudioStreamPlayer3D.new()
var fan := AudioStreamPlayer3D.new()
var rural: AudioStreamOggVorbis
var passing: AudioStreamOggVorbis
var active := false
var outside_wait := 0.0
var talk_wait := 0.0
var barks := 0
var last_dog := false
var step_distance := 0.0
var last_step := -1
var swell_time := 0.0
var swell_target := 0.0
var swell := 0.0
var duck := 0.0

func _ready() -> void:
	for player in [room,fabric,feet,cicadas,crickets,news,talk,street,fan]:
		add_child(player)
	for source in [cicadas,crickets,news,talk,street,fan]:
		source.unit_size = 3.0
		source.max_db = -13
		source.position = WINDOW
	news.position = DOOR
	talk.position = DOOR
	fan.position = Vector3(1.3,1.65,-4.04)
	room.stream = preload("res://assets/audio/room/room.ogg")
	cicadas.stream = preload("res://assets/audio/room/cicadas.ogg")
	crickets.stream = preload("res://assets/audio/room/crickets.ogg")
	news.stream = preload("res://assets/audio/room/news.ogg")
	fan.stream = preload("res://assets/audio/room/fan.ogg")
	fabric.stream = SHEETS
	# Local audition only. The public game has a complete CC0 fallback.
	if OS.has_feature("editor"):
		var path := "res://build/audio-review/"
		if FileAccess.file_exists(path+"passing.ogg"):
			passing = AudioStreamOggVorbis.load_from_file(path+"passing.ogg")
		if FileAccess.file_exists(path+"rural.ogg"):
			rural = AudioStreamOggVorbis.load_from_file(path+"rural.ogg")
			if rural:
				rural.loop = true


func stop_all() -> void:
	for player in get_children():
		player.stop()
		player.stream_paused = false
	active = false
	barks = 0
	step_distance = 0
	duck = 0

func pause_all(value: bool) -> void:
	for player in get_children():
		player.stream_paused = value

func start() -> void:
	active = true
	if rural:
		crickets.stream = rural if rng.randf()<0.5 else preload("res://assets/audio/room/crickets.ogg")
	outside_wait = rng.randf_range(4,12)
	talk_wait = rng.randf_range(7,18)
	last_dog = rng.randf()<0.5
	swell_time = 0
	swell = 0
	room.volume_db = -24
	cicadas.volume_db = -18
	crickets.volume_db = -22
	news.volume_db = -16
	for player in [room,cicadas,crickets,news]:
		player.play(rng.randf()*player.stream.get_length())

func rustle() -> void:
	fabric.volume_db = -13
	fabric.pitch_scale = rng.randf_range(0.91,1.07)
	fabric.play()

func walk(distance: float, landed: bool) -> void:
	step_distance += distance
	if step_distance < 1.55 and not landed:
		return
	step_distance = 0
	last_step = (last_step+rng.randi_range(1,FEET.size()-1))%FEET.size()
	feet.stream = FEET[last_step]
	feet.pitch_scale = rng.randf_range(0.92,1.08)
	feet.volume_db = (-9 if landed else -15)+rng.randf_range(-1,1)
	feet.play()

func outside_event() -> void:
	if barks == 0:
		street.position.x = rng.randf_range(-3.7,-0.3)
		last_dog = not last_dog and rng.randf()<0.72
		if last_dog:
			barks = rng.randi_range(1,3)
	if barks > 0:
		street.stream = BARKS[rng.randi_range(0,BARKS.size()-1)]
		street.volume_db = rng.randf_range(-21,-15)
		street.pitch_scale = rng.randf_range(0.89,1.08)
		barks -= 1
	else:
		street.stream = passing if passing and rng.randf()<0.55 else ENGINE
		street.volume_db = rng.randf_range(-23,-17)
		street.pitch_scale = rng.randf_range(0.92,1.06)
	street.play()
	outside_wait = rng.randf_range(0.65,1.25) if barks else rng.randf_range(12,26)

func tick(dt: float, fan_on: bool, warning: bool) -> void:
	if not active:
		start()
	swell_time -= dt
	if swell_time <= 0:
		swell_time = rng.randf_range(4,11)
		swell_target = rng.randf_range(-9,2)
	swell = move_toward(swell,swell_target,dt*1.6)
	duck = move_toward(duck,10.0 if warning else 0.0,dt*(55 if warning else 9))
	cicadas.volume_db = -18+swell-duck
	crickets.volume_db = -22-swell*0.35-duck
	news.volume_db = -16-duck
	fan.volume_db = -14-duck
	if fan_on and not fan.playing:
		fan.play()
	elif not fan_on and fan.playing:
		fan.stop()
	if warning:
		if street.playing:
			street.stop()
		if talk.playing:
			talk.stop()
		barks = 0
		outside_wait = maxf(outside_wait,4)
		talk_wait = maxf(talk_wait,6)
		return
	outside_wait -= dt
	talk_wait -= dt
	if outside_wait <= 0 and not street.playing and not talk.playing:
		outside_event()
	if talk_wait <= 0 and not street.playing and not talk.playing and barks == 0:
		talk.stream = TALK[rng.randi_range(0,TALK.size()-1)]
		talk.volume_db = rng.randf_range(-15,-11)
		talk.pitch_scale = rng.randf_range(0.96,1.04)
		talk.play()
		talk_wait = rng.randf_range(16,31)
