extends Node
const RES := [
	preload("res://scenes/Main.tscn"),
	preload("res://scenes/Player3D.tscn"),
	preload("res://scenes/Car3D.tscn"),
	preload("res://scenes/CameraRig.tscn"),
	preload("res://scenes/UI.tscn"),
	preload("res://scenes/Ped3D.tscn"),
	preload("res://scripts/Game.gd"),
	preload("res://scripts/Player3D.gd"),
	preload("res://scripts/Car3D.gd"),
	preload("res://scripts/CameraRig.gd"),
	preload("res://scripts/CityGenerator.gd"),
	preload("res://scripts/Ped3D.gd"),
	preload("res://assets/icon.svg")
]
func _ready() -> void:
	get_tree().change_scene_to_file("res://scenes/Main.tscn")
