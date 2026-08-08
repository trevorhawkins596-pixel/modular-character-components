class_name SpriteLayerCompositor
extends RefCounted

const MIN_SCALE := 0.3
const MAX_SCALE := 2.5

var viewport: SubViewport
var layers: Dictionary = {}
var viewport_size: Vector2
var color_key_groups: Dictionary = {}

func setup(
	p_viewport: SubViewport,
	p_layers: Dictionary,
	p_size: Vector2,
	p_color_groups: Dictionary = {}
) -> void:


	viewport = p_viewport
	layers = p_layers
	viewport_size = p_size
	color_key_groups = p_color_groups

	viewport.size = Vector2i(p_size)
	viewport.render_target_update_mode = SubViewport.UPDATE_ALWAYS



# ============================================================
# GENERIC SPRITE ACCESS
# ============================================================

func set_texture(key: String, texture: Texture2D) -> void:
	if layers.has(key):
		layers[key].texture = texture


func set_color(key: String, color: Color) -> void:
	if layers.has(key):
		layers[key].modulate = color


func get_sprite(key: String) -> Sprite2D:
	return layers.get(key, null)



# ============================================================
# COLOR INTERFACE
# ============================================================

func get_part_color(key: String) -> Color:

	var targets: Array = color_key_groups.get(key, [key])

	var sprite := get_sprite(targets[0])

	if sprite:
		return sprite.modulate

	return Color.WHITE



func apply_part_color(key: String, color: Color) -> void:

	var targets: Array = color_key_groups.get(key, [key])

	for target in targets:
		set_color(target, color)



# ============================================================
# TRANSFORM INTERFACE
# ============================================================

func get_part_transform(keys: Array) -> Dictionary:

	if keys.is_empty():
		return {}

	var sprite := get_sprite(keys[0])

	if sprite == null:
		return {}

	return {
		"position": sprite.position,
		"scale": sprite.scale.x,
		"rotation": sprite.rotation_degrees
	}



func apply_part_transform(keys: Array, saved: Dictionary) -> void:

	if saved.is_empty() or keys.is_empty():
		return

	var primary := get_sprite(keys[0])

	if primary == null:
		return


	primary.position = saved.get(
		"position",
		primary.position
	)

	primary.scale = Vector2.ONE * saved.get(
		"scale",
		1.0
	)

	primary.rotation_degrees = saved.get(
		"rotation",
		0.0
	)


	if keys.size() == 2:

		var secondary := get_sprite(keys[1])

		if secondary:

			secondary.position = Vector2(
				viewport_size.x - primary.position.x,
				primary.position.y
			)

			secondary.scale = primary.scale

			secondary.rotation_degrees = -primary.rotation_degrees



# ============================================================
# NUDGING
# ============================================================

func nudge_position(keys: Array, delta: Vector2) -> void:

	if keys.is_empty():
		return

	var primary := get_sprite(keys[0])

	if primary == null:
		return


	primary.position += delta


	if keys.size() == 2:

		var secondary := get_sprite(keys[1])

		if secondary:
			secondary.position = Vector2(
				viewport_size.x - primary.position.x,
				primary.position.y
			)



func nudge_scale(keys: Array, delta: float) -> void:

	if keys.is_empty():
		return

	var primary := get_sprite(keys[0])

	if primary == null:
		return


	var new_scale := clampf(
		primary.scale.x + delta,
		MIN_SCALE,
		MAX_SCALE
	)

	primary.scale = Vector2.ONE * new_scale


	if keys.size() == 2:

		var secondary := get_sprite(keys[1])

		if secondary:
			secondary.scale = primary.scale



func nudge_rotation(keys: Array, delta: float) -> void:

	if keys.is_empty():
		return

	var primary := get_sprite(keys[0])

	if primary == null:
		return


	primary.rotation_degrees += delta


	if keys.size() == 2:

		var secondary := get_sprite(keys[1])

		if secondary:
			secondary.rotation_degrees = -primary.rotation_degrees
func bake_onto(mesh_instance: MeshInstance3D, surface_index: int = 0, transparent: bool = false) -> void:
	if mesh_instance == null:
		return

	var mat := mesh_instance.get_surface_override_material(surface_index) as StandardMaterial3D

	if mat == null:
		mat = StandardMaterial3D.new()
		mesh_instance.set_surface_override_material(surface_index, mat)

	if transparent:
		mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		mat.cull_mode = BaseMaterial3D.CULL_DISABLED
	else:
		mat.transparency = BaseMaterial3D.TRANSPARENCY_DISABLED
		mat.cull_mode = BaseMaterial3D.CULL_BACK

	mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mat.albedo_texture = viewport.get_texture()
	
