extends Node3D
class_name DistrictBlockout

func _ready() -> void:
	_build_ground()
	_build_street()
	_build_sidewalks()
	_build_buildings()

func _build_ground() -> void:
	_add_box("Ground", Vector3(0, -0.3, 0), Vector3(100, 0.5, 100), Color(0.24, 0.34, 0.25), true)

func _build_street() -> void:
	_add_box("Street", Vector3(0, -0.025, 0), Vector3(12, 0.05, 90), Color(0.12, 0.13, 0.14), false)
	for z in range(-40, 41, 8):
		_add_box("RoadMarking", Vector3(0, 0.01, z), Vector3(0.18, 0.025, 3.5), Color(0.88, 0.84, 0.65), false)

func _build_sidewalks() -> void:
	for side in [-1.0, 1.0]:
		_add_box("Sidewalk", Vector3(side * 8.0, 0.12, 0), Vector3(3.5, 0.24, 90), Color(0.48, 0.48, 0.45), true)

func _build_buildings() -> void:
	var lots := [
		Vector3(-16, 2.0, -27), Vector3(-25, 2.8, -8), Vector3(-17, 2.2, 18),
		Vector3(16, 2.4, -30), Vector3(25, 3.0, -8), Vector3(17, 2.1, 20)
	]
	var palette := [Color(0.66, 0.58, 0.48), Color(0.55, 0.62, 0.66), Color(0.68, 0.67, 0.58)]
	for i in range(lots.size()):
		var size := Vector3(9.0, lots[i].y * 2.0, 10.0)
		_add_box("House_%02d" % i, lots[i], size, palette[i % palette.size()], true)
		_add_box("Roof_%02d" % i, lots[i] + Vector3(0, size.y * 0.5 + 0.25, 0), Vector3(9.5, 0.5, 10.5), Color(0.22, 0.19, 0.18), false)

func _add_box(node_name: String, position: Vector3, size: Vector3, color: Color, solid: bool) -> void:
	var mesh_instance := MeshInstance3D.new()
	mesh_instance.name = node_name
	mesh_instance.position = position
	var box_mesh := BoxMesh.new()
	box_mesh.size = size
	mesh_instance.mesh = box_mesh
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = 0.92
	mesh_instance.material_override = material
	add_child(mesh_instance)

	if solid:
		var body := StaticBody3D.new()
		body.name = "%sCollision" % node_name
		body.position = position
		var collision := CollisionShape3D.new()
		var shape := BoxShape3D.new()
		shape.size = size
		collision.shape = shape
		body.add_child(collision)
		add_child(body)
