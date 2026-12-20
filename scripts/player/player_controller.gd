extends CharacterBody3D
class_name PlayerController

signal camera_mode_changed(mode_name: String)

@export_category("Movement")
@export var walk_speed: float = 5.0
@export var sprint_speed: float = 8.0
@export var acceleration: float = 18.0
@export var jump_velocity: float = 4.5
@export var gravity: float = 18.0

@export_category("Camera")
@export_range(0.0005, 0.01, 0.0001) var mouse_sensitivity: float = 0.002
@export_range(30.0, 89.0, 1.0) var pitch_limit_degrees: float = 80.0

@onready var camera_pivot: Node3D = $CameraPivot
@onready var third_person_camera: Camera3D = $CameraPivot/SpringArm3D/ThirdPersonCamera
@onready var first_person_camera: Camera3D = $CameraPivot/FirstPersonCamera
@onready var body_visual: MeshInstance3D = $BodyVisual

var _pitch: float = 0.0
var _first_person: bool = false

func _ready() -> void:
	add_to_group("player")
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	_set_camera_mode(false)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("toggle_camera"):
		_set_camera_mode(not _first_person)
		get_viewport().set_input_as_handled()
	elif event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	elif event is InputEventMouseButton and event.pressed:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	elif event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		camera_pivot.rotation.y -= event.screen_relative.x * mouse_sensitivity
		_pitch = clampf(
			_pitch - event.screen_relative.y * mouse_sensitivity,
			deg_to_rad(-pitch_limit_degrees),
			deg_to_rad(pitch_limit_degrees)
		)
		camera_pivot.rotation.x = _pitch

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= gravity * delta
	elif Input.is_action_just_pressed("jump"):
		velocity.y = jump_velocity

	var input_vector := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var camera_basis := camera_pivot.global_basis
	var forward := -camera_basis.z
	var right := camera_basis.x
	forward.y = 0.0
	right.y = 0.0
	forward = forward.normalized()
	right = right.normalized()

	var direction := (right * input_vector.x + forward * -input_vector.y).normalized()
	var target_speed := sprint_speed if Input.is_action_pressed("sprint") else walk_speed
	var target_velocity := direction * target_speed
	velocity.x = move_toward(velocity.x, target_velocity.x, acceleration * delta)
	velocity.z = move_toward(velocity.z, target_velocity.z, acceleration * delta)

	if direction.length_squared() > 0.001:
		var target_yaw := atan2(-direction.x, -direction.z)
		body_visual.rotation.y = lerp_angle(body_visual.rotation.y, target_yaw, minf(12.0 * delta, 1.0))

	move_and_slide()

func _set_camera_mode(use_first_person: bool) -> void:
	_first_person = use_first_person
	first_person_camera.current = _first_person
	third_person_camera.current = not _first_person
	body_visual.visible = not _first_person
	camera_mode_changed.emit("Première personne" if _first_person else "Troisième personne")

func get_camera_mode_name() -> String:
	return "Première personne" if _first_person else "Troisième personne"
