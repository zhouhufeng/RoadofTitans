extends StaticBody3D
## Builds a whole little world out of math!
##
## The hills come from "noise" — smooth, natural-looking random bumps (the same
## idea games like Minecraft use). We build a grid of points, lift each one to
## the noise height, and that becomes our land. The very same noise tells the
## trees where the ground is, so they sit neatly on the hills. Low areas fill
## with water to make ponds.

## How many squares across the land is. Bigger = more detailed but slower.
@export var grid: int = 128
## How many meters wide each square is. grid × cell = total size.
@export var cell: float = 4.0
## How tall the tallest hills are, in meters.
@export var amplitude: float = 45.0
## Water fills any land lower than this height (so lakes sit in the valleys).
@export var water_level: float = 14.0
## How many trees to scatter.
@export var tree_count: int = 170
## The tree to plant (a PackedScene). Set in the editor.
@export var tree_scene: PackedScene

var _noise := FastNoiseLite.new()


func _ready() -> void:
	# Set up the noise that shapes our hills.
	_noise.noise_type = FastNoiseLite.TYPE_SIMPLEX_SMOOTH
	_noise.frequency = 0.009
	_noise.fractal_octaves = 4
	_noise.seed = 1337

	_build_land()
	_add_water()
	if tree_scene != null:
		_plant_trees()
	# After everything exists, drop each dinosaur onto the ground.
	_place_creatures_on_ground.call_deferred()


## The height of the land at any world position. Trees and dinosaurs use this
## to know where the ground is.
func height_at(world_x: float, world_z: float) -> float:
	var n := _noise.get_noise_2d(world_x, world_z)  # a value from -1 to 1
	return amplitude * (n * 0.5 + 0.5)              # turned into 0 .. amplitude


# Pick a colour for the land based on how high it is: sand near the water,
# grass on the hills, rock higher up, and snow on the peaks.
func _colour_for(h: float) -> Color:
	if h < water_level + 1.5:
		return Color(0.74, 0.66, 0.44)    # sandy shore
	elif h < amplitude * 0.6:
		return Color(0.22, 0.42, 0.16)    # green grass
	elif h < amplitude * 0.82:
		return Color(0.4, 0.35, 0.29)     # bare rock
	else:
		return Color(0.95, 0.96, 0.98)    # snowy peak


func _build_land() -> void:
	var n := grid
	var w := n + 1
	var half := n * cell * 0.5

	# Build the visible hilly surface, one coloured point at a time.
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	for j in w:
		for i in w:
			var wx := i * cell - half
			var wz := j * cell - half
			var h := height_at(wx, wz)
			# Vertex colours are treated as linear, so convert from sRGB or
			# they render washed-out and pale.
			st.set_color(_colour_for(h).srgb_to_linear())
			st.set_uv(Vector2(float(i) / n, float(j) / n))
			st.add_vertex(Vector3(wx, h, wz))
	# Join the points up into triangles.
	for j in n:
		for i in n:
			var a := j * w + i
			var b := a + 1
			var c := a + w
			var d := c + 1
			# Wind the triangles counter-clockwise seen from above so their
			# fronts (and normals) face the sky — otherwise they'd be culled
			# and you'd see straight through the ground.
			st.add_index(a); st.add_index(b); st.add_index(c)
			st.add_index(b); st.add_index(d); st.add_index(c)
	st.generate_normals()

	var mi := MeshInstance3D.new()
	mi.name = "Surface"
	mi.mesh = st.commit()
	var mat := StandardMaterial3D.new()
	mat.vertex_color_use_as_albedo = true
	mat.roughness = 1.0
	mi.material_override = mat
	add_child(mi)

	# Build the matching invisible collision so dinosaurs can walk on it.
	var data := PackedFloat32Array()
	for j in w:
		for i in w:
			data.append(height_at(i * cell - half, j * cell - half))
	var shape := HeightMapShape3D.new()
	shape.map_width = w
	shape.map_depth = w
	shape.map_data = data
	var cs := CollisionShape3D.new()
	cs.shape = shape
	cs.scale = Vector3(cell, 1.0, cell)   # stretch the 1-unit grid to cell metres
	add_child(cs)


func _add_water() -> void:
	var plane := PlaneMesh.new()
	plane.size = Vector2(grid * cell, grid * cell)
	var mi := MeshInstance3D.new()
	mi.name = "Water"
	mi.mesh = plane
	mi.position.y = water_level
	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color(0.2, 0.45, 0.7, 0.6)
	mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mat.roughness = 0.08
	mat.metallic = 0.3
	mi.material_override = mat
	add_child(mi)


func _plant_trees() -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = 2024
	var edge := grid * cell * 0.5 - 6.0
	var planted := 0
	var tries := 0
	while planted < tree_count and tries < tree_count * 6:
		tries += 1
		var wx := rng.randf_range(-edge, edge)
		var wz := rng.randf_range(-edge, edge)
		var h := height_at(wx, wz)
		if h < water_level + 1.5:
			continue   # don't plant trees in the water
		if h > amplitude * 0.78:
			continue   # or on the snowy peaks
		var tree := tree_scene.instantiate()
		add_child(tree)
		tree.global_position = Vector3(wx, h, wz)
		tree.rotate_y(rng.randf() * TAU)
		var s := rng.randf_range(0.8, 1.6)
		tree.scale = Vector3(s, s, s)
		planted += 1


func _place_creatures_on_ground() -> void:
	for c in get_tree().get_nodes_in_group("creatures"):
		var p: Vector3 = c.global_position
		c.global_position = Vector3(p.x, height_at(p.x, p.z) + 1.0, p.z)
