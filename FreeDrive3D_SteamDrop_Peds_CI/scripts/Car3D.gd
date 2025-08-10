extends VehicleBody3D
class_name Car3D
@export var max_engine_force := 2200.0
@export var max_brake := 40.0
@export var max_steer := 0.45
var driver: Node = null
func _physics_process(_delta: float) -> void:
	if driver != null:
		var t := 0.0
		if Input.is_action_pressed("move_forward"): t += 1.0
		if Input.is_action_pressed("move_back"): t -= 1.0
		engine_force = max_engine_force * max(t, 0.0)
		brake = (max_brake if t < 0.0 else 0.0)
		steering = 0.0
		if Input.is_action_pressed("move_left"): steering -= max_steer
		if Input.is_action_pressed("move_right"): steering += max_steer
		if Input.is_action_pressed("handbrake"): brake = max_brake * 1.5
		if Input.is_action_just_pressed("interact"):
			if get_tree().current_scene.has_method("exit_car"):
				get_tree().current_scene.exit_car()
	else:
		engine_force = 0.0; brake = 0.0; steering = 0.0
