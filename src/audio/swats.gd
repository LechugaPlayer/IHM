extends Node

const AIR := [preload("res://assets/audio/swing.wav"), preload("res://assets/audio/swing_fast.wav")]
const HITS := [preload("res://assets/audio/clap.wav"),preload("res://assets/audio/slap.wav"),preload("res://assets/audio/zap.wav")]
const STEPS := [preload("res://assets/audio/step1.wav"),preload("res://assets/audio/step2.wav"),preload("res://assets/audio/step3.wav")]
const DOOR := preload("res://assets/audio/door.wav")
var whoosh := AudioStreamPlayer.new()
var contact := AudioStreamPlayer.new()
var hall := AudioStreamPlayer3D.new()
var button := AudioStreamPlayer3D.new()
var last_beat := -1
var audio_rng := RandomNumberGenerator.new()

func _ready() -> void:
	for player in [whoosh,contact,hall,button]:
		add_child(player)
	hall.position = Vector3(4,0.5,-4.2)
	hall.attenuation_model = AudioStreamPlayer3D.ATTENUATION_DISABLED
	button.position = Vector3(1.3,1.65,-4.04)
	button.stream = preload("res://assets/audio/room/click.ogg")
	button.volume_db = -12
	contact.volume_db = -6

func swing(hands: bool) -> void:
	whoosh.stream = AIR[audio_rng.randi_range(0,AIR.size()-1)]
	whoosh.volume_db = -16 if hands else -9
	whoosh.pitch_scale = audio_rng.randf_range(0.94,1.08)
	whoosh.play()

func play_hit(weapon: int) -> void:
	contact.stream = HITS[weapon]
	contact.pitch_scale = audio_rng.randf_range(0.95,1.05)
	contact.play()

func approach(seconds: float, muted: bool) -> void:
	if seconds <= 0:
		last_beat = -1
		return
	var beat := clampi(int((5.0-seconds)*2),0,9)
	if beat == last_beat:
		return
	last_beat = beat
	if muted:
		return
	hall.stream = DOOR if beat==9 else STEPS[beat%3]
	hall.volume_db = -20+beat*1.4
	hall.pitch_scale = 1.0 if beat==9 else audio_rng.randf_range(0.89,1.04)
	hall.play()

func stop_all() -> void:
	for player in [whoosh,contact,hall,button]:
		player.stop()

func pause_all(value: bool) -> void:
	for player in [whoosh,contact,hall,button]:
		player.stream_paused = value

