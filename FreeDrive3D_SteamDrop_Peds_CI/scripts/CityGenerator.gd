extends Node3D

@export var city_size_x := 28
@export var city_size_z := 22
@export var block_size := 18.0
@export var road_width := 6.0
@export var building_min_h := 6.0
@export var building_max_h := 32.0

var _building_aabbs: Array = []

func _ready() -> void:
	_build_ground()
	_build_roads_and_buildings()

func _build_ground() -> void:
	var ground := MeshInstance3D.new()
	var plane := PlaneMesh.new()
	plane.size = Vector2(city_size_x * block_size, city_size_z * block_size)
	ground.mesh = plane
	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color(0.11,0.14,0.17)
	ground.material_override = mat
	add_child(ground)

func _build_roads_and_buildings() -> void:
	var road_mat := StandardMaterial3D.new()
	road_mat.albedo_color = Color(0.18,0.22,0.27)

	# road grid visuals
	for x in range(0, city_size_x+1):
		var r1 := MeshInstance3D.new()
		var m1 := BoxMesh.new()
		m1.size = Vector3(2.0, 0.2, city_size_z * block_size + road_width)
		r1.mesh = m1
		r1.material_override = road_mat
		r1.translation = Vector3(x * block_size - (city_size_x*block_size)/2.0, 0.1, 0.0)
		add_child(r1)
	for z in range(0, city_size_z+1):
		var r2 := MeshInstance3D.new()
		var m2 := BoxMesh.new()
		m2.size = Vector3(city_size_x * block_size + road_width, 0.2, 2.0)
		r2.mesh = m2
		r2.material_override = road_mat
		r2.translation = Vector3(0.0, 0.1, z * block_size - (city_size_z*block_size)/2.0)
		add_child(r2)

	# buildings with colliders (skip main road corridors to shape blocks)
	randomize()
	var bmat1 := StandardMaterial3D.new(); bmat1.albedo_color = Color(0.28,0.35,0.45)
	var bmat2 := StandardMaterial3D.new(); bmat2.albedo_color = Color(0.22,0.29,0.38)

	for ix in range(city_size_x):
		for iz in range(city_size_z):
			if ix % 4 == 0 or iz % 4 == 0:
				continue
			var center_x := ix * block_size - (city_size_x*block_size)/2.0 + block_size*0.5
			var center_z := iz * block_size - (city_size_z*block_size)/2.0 + block_size*0.5
			var size_x := block_size*0.7 * randf_range(0.8, 1.0)
			var size_z := block_size*0.7 * randf_range(0.8, 1.0)
			var h := randf_range(building_min_h, building_max_h)

			var b := MeshInstance3D.new()
			var bm := BoxMesh.new()
			bm.size = Vector3(size_x, h, size_z)
			b.mesh = bm
			b.material_override = (bmat1 if (ix+iz) % 2 == 0 else bmat2)
			b.translation = Vector3(center_x, h/2.0, center_z)
			add_child(b)

			var body := StaticBody3D.new()
			var shape := CollisionShape3D.new()
			var box := BoxShape3D.new()
			box.size = Vector3(size_x, h, size_z)
			shape.shape = box
			body.add_child(shape)
			body.translation = Vector3(center_x, h/2.0, center_z)
			add_child(body)

			_building_aabbs.append({ "min_x": center_x - size_x*0.5, "max_x": center_x + size_x*0.5,
				"min_z": center_z - size_z*0.5, "max_z": center_z + size_z*0.5 })

	# world bounds colliders
	var sx := city_size_x*block_size
	var sz := city_size_z*block_size
	_add_bound(Vector3(0,2,-sz/2.0-1.0), Vector3(sx+8.0, 4.0, 2.0))
	_add_bound(Vector3(0,2, sz/2.0+1.0), Vector3(sx+8.0, 4.0, 2.0))
	_add_bound(Vector3(-sx/2.0-1.0,2,0), Vector3(2.0, 4.0, sz+8.0))
	_add_bound(Vector3( sx/2.0+1.0,2,0), Vector3(2.0, 4.0, sz+8.0))

func _add_bound(pos: Vector3, size: Vector3) -> void:
	var body := StaticBody3D.new()
	var shape := CollisionShape3D.new()
	var box := BoxShape3D.new()
	box.size = size
	shape.shape = box
	body.add_child(shape)
	body.translation = pos
	add_child(body)

func get_walk_bounds() -> Dictionary:
	return {
		"min_x": -(city_size_x*block_size)/2.0 + 2.0,
		"max_x":  (city_size_x*block_size)/2.0 - 2.0,
		"min_z": -(city_size_z*block_size)/2.0 + 2.0,
		"max_z":  (city_size_z*block_size)/2.0 - 2.0
	}

func point_inside_any_building(p: Vector3) -> bool:
	for a in _building_aabbs:
		if p.x >= a.min_x and p.x <= a.max_x and p.z >= a.min_z and p.z <= a.max_z:
			return true
	return false
