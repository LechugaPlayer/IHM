extends Node3D

var camera := Camera3D.new()
var kid := Node3D.new()
var arm := Node3D.new()
const HAND = preload("res://assets/characters/Hand.glb")
var palms := [HAND.instantiate(),HAND.instantiate()]
var fan: Node3D
var swatter := preload("res://assets/props/Swatter.glb").instantiate()
var racket := preload("res://assets/props/Racket.glb").instantiate()
var door_light: MeshInstance3D


func block(parent: Node3D, pos: Vector3, size: Vector3, color: String, round_shape := false) -> MeshInstance3D:
	var item := MeshInstance3D.new()
	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color(color)
	item.mesh = SphereMesh.new() if round_shape else BoxMesh.new()
	item.material_override = mat
	item.scale = size
	item.position = pos
	parent.add_child(item)
	return item

func _ready() -> void:
	add_child(camera)
	camera.fov = 76
	camera.near = 0.025
	var sun := DirectionalLight3D.new()
	add_child(sun)
	sun.rotation_degrees = Vector3(-52, -32, 0)
	sun.shadow_enabled = true
	sun.light_energy = 0.65
	var world := Environment.new()
	world.background_mode = Environment.BG_COLOR
	world.background_color = Color("111933")
	world.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	world.ambient_light_color = Color("bbcafa")
	world.ambient_light_energy = 0.65
	camera.environment = world
	block(self, Vector3(0,-0.17,0), Vector3(12,0.3,9),"493950")
	for x in 12:
		for z in 9:
			block(self,Vector3(x-5.5,-0.02,z-4),Vector3(0.986,0.04,0.986),"bf8071" if (x+z)%2 else "cc9080")
	block(self,Vector3(-6,1.8,0),Vector3(0.16,3.6,9),"707dad")
	block(self,Vector3(0,1.8,-4.5),Vector3(12,3.6,0.16),"8794bd")
	# Window and hallway door.
	block(self,Vector3(-2,2.25,-4.36),Vector3(3.5,2,0.09),"243368")
	for x in [-3.75,-2.0,-0.25]:
		block(self,Vector3(x,2.25,-4.26),Vector3(0.1,2.1,0.1),"ffdb96")
	block(self,Vector3(-2,2.25,-4.25),Vector3(3.6,0.08,0.1),"ffdb96")
	block(self,Vector3(-1.2,2.8,-4.29),Vector3(0.45,0.45,0.06),"ffe7ac",true)
	block(self,Vector3(4,1.45,-4.32),Vector3(2,2.9,0.15),"694453")
	door_light = block(self,Vector3(4,0.08,-4.18),Vector3(2,0.16,0.1),"ffc537")
	block(self,Vector3(4.7,1.3,-4.16),Vector3.ONE*0.19,"ffcf68",true)
	var bed := preload("res://assets/environments/Bed.glb").instantiate()
	add_child(bed)
	bed.position.x = -4
	var lamp := OmniLight3D.new()
	add_child(lamp)
	lamp.position = Vector3(-4,2.5,0)
	lamp.light_color = Color("ffae60")
	lamp.light_energy = 2.4
	lamp.omni_range = 6
	var unit := preload("res://assets/props/Fan.glb").instantiate()
	add_child(unit)
	unit.position = Vector3(1.3,1.65,-4.04)
	fan = unit.get_node("Blades")
	add_child(kid)
	# Close the two open sides of the old cutaway room.
	block(self,Vector3(6,1.8,0),Vector3(0.16,3.6,9),"707dad")
	block(self,Vector3(0,1.8,4.5),Vector3(12,3.6,0.16),"8794bd")
	var ceiling := block(self,Vector3(0,3.7,0),Vector3(12,0.2,9),"d3ccdb")
	ceiling.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	camera.add_child(arm)
	for palm in palms:
		camera.add_child(palm)
		palm.get_node("Palm").cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	arm.scale = Vector3.ONE*0.069
	for tool in [swatter,racket]:
		arm.add_child(tool)
		for piece in tool.get_children():
			piece.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF

const Insect = preload("../mosquito/mosquito.gd")

func mosquito() -> Insect:
	var insect := Insect.new()
	add_child(insect)
	return insect
