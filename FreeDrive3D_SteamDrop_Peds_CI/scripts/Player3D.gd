extends CharacterBody3D
@export var speed := 6.0
@export var jump_velocity := 4.0
@export var mouse_sens := 0.15
var gravity := ProjectSettings.get_setting("physics/3d/default_gravity")
@onready var head := Node3D.new()
@onready var camera := Camera3D.new()
func _ready() -> void:
	add_child(head); head.translation = Vector3(0,1.2,0)
	head.add_child(camera); camera.translation = Vector3(0,0.4,0)
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		rotation_degrees.y -= event.relative.x * mouse_sens
		head.rotation_degrees.x = clamp(head.rotation_degrees.x - event.relative.y * mouse_sens, -75.0, 75.0)
func _physics_process(delta: float) -> void:
	var dir := Vector3.ZERO
	var forward := -global_transform.basis.z
	var right := global_transform.basis.x
	if Input.is_action_pressed("move_forward"): dir += forward
	if Input.is_action_pressed("move_back"): dir -= forward
	if Input.is_action_pressed("move_left"): dir -= right
	if Input.is_action_pressed("move_right"): dir += right
	dir.y = 0.0; dir = dir.normalized()
	var vel := velocity
	if not is_on_floor(): vel.y -= gravity * delta
	else:
		if Input.is_action_just_pressed("jump"): vel.y = jump_velocity
	vel.x = dir.x * speed; vel.z = dir.z * speed
	velocity = vel; move_and_slide()
	if Input.is_action_just_pressed("interact"):
		var car := get_tree().current_scene.get_node("Car") if get_tree().current_scene.has_node("Car") else null
		if car and global_transform.origin.distance_to(car.global_transform.origin) < 3.0:
			if get_tree().current_scene.has_method("switch_to_car"):
				get_tree().current_scene.switch_to_car()
