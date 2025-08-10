extends CharacterBody3D

@export var walk_speed := 2.2
@export var turn_speed := 3.0

var target_dir := Vector3.ZERO
var change_timer := 0.0

func _ready() -> void:
	_pick_new_dir()

func _physics_process(delta: float) -> void:
	change_timer -= delta
	if change_timer <= 0.0 or randf() < 0.01:
		_pick_new_dir()

	# move
	var vel := velocity
	var desired := target_dir * walk_speed
	vel.x = lerp(vel.x, desired.x, 0.1)
	vel.z = lerp(vel.z, desired.z, 0.1)
	# gravity
	var g := ProjectSettings.get_setting("physics/3d/default_gravity")
	if not is_on_floor():
		vel.y -= g * delta
	velocity = vel
	move_and_slide()

	# rotate toward movement
	var flat := Vector2(velocity.x, velocity.z)
	if flat.length() > 0.1:
		var yaw := atan2(-velocity.z, velocity.x)
		rotation.y = lerp_angle(rotation.y, yaw, turn_speed * delta)

func _pick_new_dir() -> void:
	# random direction, biased to keep walking
	var ang := randf_range(-PI, PI)
	target_dir = Vector3(cos(ang), 0, sin(ang))
	change_timer = randf_range(1.5, 4.0)
