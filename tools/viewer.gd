extends Node3D

const MODELS = [preload("res://assets/mosquitoes/Mosquito.glb"),
	preload("res://assets/props/Swatter.glb"),preload("res://assets/props/Racket.glb"),
	preload("res://assets/props/Fan.glb"),preload("res://assets/environments/Bed.glb"),preload("res://assets/characters/Hand.glb")]
const NAMES = ["Mosquito", "Swatter", "Electric racket", "Wall fan", "Bed", "Open hand"]
var lens := Camera3D.new()
var key := DirectionalLight3D.new()
var subject: Node3D
var caption := Label.new()
var index := 0
var clock := 0.0
var stopped := false
var zoom := 1.0
var yaw := 0.6
var tilt := 0.25
var speed := 1.0
var triangles := 0

func _ready() -> void:
	add_child(lens)
	lens.fov = 39
	lens.environment = Environment.new()
	lens.environment.background_mode = Environment.BG_COLOR
	lens.environment.background_color = Color("232742")
	lens.environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	lens.environment.ambient_light_color = Color("efdfff")
	lens.environment.ambient_light_energy = 0.57
	add_child(key)
	key.rotation_degrees = Vector3(-46,-36,0)
	key.light_energy = 0.84
	caption.position = Vector2(46,30)
	caption.add_theme_font_size_override("font_size",25)
	caption.modulate = Color("ffda89")
	add_child(caption)
	var help := Label.new()
	help.text = "1–6   Select     /     Drag   Orbit     /     Scroll   Zoom     /     Space   Pause     /     S   Slow     /     L   Light     /     R   Reset"
	help.position = Vector2(46,658)
	help.add_theme_font_size_override("font_size",18)
	add_child(help)
	select(0)
	if OS.get_cmdline_user_args().has("capture"):
		for i in MODELS.size():
			select(i)
			await RenderingServer.frame_post_draw
			var img := get_viewport().get_texture().get_image()
			img.resize(640,360)
			img.save_png("res://build/model%d.png"%i)
		get_tree().quit()

func select(i: int) -> void:
	if subject:
		subject.queue_free()
	index = i
	subject = MODELS[i].instantiate()
	add_child(subject)
	triangles = 0
	for part in subject.get_children():
		triangles += part.mesh.get_faces().size()/3
	yaw = 0.65 if i==0 or i==4 else 0.19
	tilt = 0.47 if i==4 else 0.14
	zoom = 1
	clock = 0
	update_caption()
	orbit()

func update_caption() -> void:
	caption.text = "0%d   /   %s      ·      %d triangles      ·      %s" % [index+1,NAMES[index],triangles,"Paused" if stopped else str(speed)+"x"]

func orbit() -> void:
	var pivot := Vector3.UP*float([0,-1.06,-1.06,0,0.65,-0.38][index])
	lens.position = pivot + Vector3(sin(yaw)*cos(tilt),sin(tilt),cos(yaw)*cos(tilt))*float([4.3,7.8,7.8,4.05,8.4,3.65][index])*zoom
	lens.look_at(pivot)

func _input(e: InputEvent) -> void:
	if e is InputEventMouseMotion and e.button_mask & MOUSE_BUTTON_MASK_LEFT:
		yaw -= e.relative.x*0.009
		tilt = clampf(tilt+e.relative.y*0.009,-1.52,1.52)
	if e is InputEventMouseButton and e.pressed:
		if e.button_index == MOUSE_BUTTON_WHEEL_UP:
			zoom = maxf(0.3,zoom*0.9)
		if e.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			zoom = minf(3.0,zoom/0.9)
	if e is InputEventKey and e.pressed and not e.echo:
		if e.keycode>=KEY_1 and e.keycode<=KEY_6:
			select(e.keycode-KEY_1)
		match e.keycode:
			KEY_R: select(index)
			KEY_L: key.rotate_y(PI/3)
			KEY_SPACE: stopped = not stopped
			KEY_S: speed = 1.0 if speed<1 else 0.15
			KEY_ESCAPE: get_tree().quit()
		update_caption()
	orbit()

func _process(dt: float) -> void:
	if stopped:
		return
	clock += dt*speed
	match index:
		0:
			subject.position.y = 0.055*sin(clock*4)
			subject.get_node("WingLeft").rotation.z = -sin(clock*35)*0.65
			subject.get_node("WingRight").rotation.z = sin(clock*35)*0.65
		1,2:
			subject.rotation.z = 0.1*sin(clock*3)
		3: subject.get_node("Blades").rotation.z = clock*6
