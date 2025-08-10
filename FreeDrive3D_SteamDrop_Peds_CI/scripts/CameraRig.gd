extends Node3D
@export var height := 6.0
@export var distance := 8.0
@export var follow_speed := 6.0
@onready var cam := $Camera3D
var target: Node3D = null
func set_target(t: Node3D) -> void: target = t
func _process(delta: float) -> void:
	if target == null: return
	var tgt := target.global_transform.origin
	var back := -target.global_transform.basis.z
	var desired := tgt + back * distance + Vector3.UP * height
	global_transform.origin = global_transform.origin.lerp(desired, 1.0 - pow(0.001, delta))
	cam.look_at(tgt, Vector3.UP)
