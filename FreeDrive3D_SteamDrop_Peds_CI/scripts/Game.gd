extends Node3D
@onready var player := $Player
@onready var car := $Car
@onready var camrig := $CamRig
@onready var ui := $UI
@onready var peds := $Peds
@onready var city := $City

var controlled: Node3D

func _ready() -> void:
	controlled = player
	camrig.call("set_target", controlled)
	ui.call("set_tip", "On foot: WASD move, Space jump, E enter car. Mouse to look. Esc pause.")
	# spawn pedestrians after city is generated
	call_deferred("_spawn_pedestrians", 35)

func _process(_dt: float) -> void:
	if Input.is_action_just_pressed("pause"):
		get_tree().paused = not get_tree().paused
		ui.call("set_pause", get_tree().paused)

func _spawn_pedestrians(count: int) -> void:
	var ped_scene: PackedScene = load("res://scenes/Ped3D.tscn")
	var aabb := city.call("get_walk_bounds") # Rect-like dict
	var tries := 0
	var spawned := 0
	while spawned < count and tries < count * 20:
		tries += 1
		var x := randf_range(aabb.min_x+4.0, aabb.max_x-4.0)
		var z := randf_range(aabb.min_z+4.0, aabb.max_z-4.0)
		var pos := Vector3(x, 0.6, z)
		# ensure not inside a building
		if city.call("point_inside_any_building", pos):
			continue
		var ped = ped_scene.instantiate()
		ped.global_transform.origin = pos
		peds.add_child(ped)
		spawned += 1
	ui.call("set_subtitle", "Pedestrians: %d" % spawned)

func switch_to_car() -> void:
	controlled = car
	player.hide()
	player.set_physics_process(false)
	car.driver = player
	camrig.call("set_target", car)
	ui.call("set_tip", "Driving: W throttle, S brake/reverse, A/D steer, Ctrl handbrake, E exit")

func exit_car() -> void:
	car.driver = null
	controlled = player
	player.global_transform.origin = car.global_transform.origin + Vector3.RIGHT.rotated(Vector3.UP, car.rotation.y) * 2.2
	player.show()
	player.set_physics_process(true)
	camrig.call("set_target", player)
	ui.call("set_tip", "On foot: WASD move, Space jump, E enter car. Mouse to look.")
