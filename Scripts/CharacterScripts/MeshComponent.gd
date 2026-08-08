extends Node3D
class_name MeshComponent

@onready var bone_attachment: BoneAttachment3D = $"../AnimatedModular/MainArmature/Skeleton3D/BoneAttachment3D"
@onready var head_marker: Marker3D = $"../AnimatedModular/MainArmature/Skeleton3D/BoneAttachment3D/HeadMarker"
@onready var skeleton: Skeleton3D = $"../AnimatedModular/MainArmature/Skeleton3D"
@onready var shirt_slot: Node3D = $"../AnimatedModular/MainArmature/Skeleton3D/ShirtSlot"
@onready var pants_slot: Node3D = $"../AnimatedModular/MainArmature/Skeleton3D/PantsSlot"
@onready var shoe_slot: Node3D = $"../AnimatedModular/MainArmature/Skeleton3D/ShoeSlot"
@onready var hat_slot: Node3D = $"../AnimatedModular/MainArmature/Skeleton3D/BoneAttachment3D/HatSlot"

@onready var neck: MeshInstance3D = $"../AnimatedModular/MainArmature/Skeleton3D/Neck"
@onready var torso: MeshInstance3D = $"../AnimatedModular/MainArmature/Skeleton3D/Torso"
@onready var l_upper_arm: MeshInstance3D = $"../AnimatedModular/MainArmature/Skeleton3D/LUpperArm"
@onready var l_lower_arm: MeshInstance3D = $"../AnimatedModular/MainArmature/Skeleton3D/LLowerArm"
@onready var r_upper_arm: MeshInstance3D = $"../AnimatedModular/MainArmature/Skeleton3D/RUpperArm"
@onready var r_lower_arm: MeshInstance3D = $"../AnimatedModular/MainArmature/Skeleton3D/RLowerArm"
@onready var hands: MeshInstance3D = $"../AnimatedModular/MainArmature/Skeleton3D/Hands"
@onready var thighs: MeshInstance3D = $"../AnimatedModular/MainArmature/Skeleton3D/Thighs"
@onready var knee: MeshInstance3D = $"../AnimatedModular/MainArmature/Skeleton3D/Knee"
@onready var shins: MeshInstance3D = $"../AnimatedModular/MainArmature/Skeleton3D/Shins"
@onready var feet: MeshInstance3D = $"../AnimatedModular/MainArmature/Skeleton3D/Feet"

@onready var face_component: FaceComponent = $"../FaceComponent"
@onready var decals: DecalComponent = $"../DecalComponent"
var body_meshes: Dictionary = {}

const SIMPLE_SKIN_PARTS = [
	"neck",
	"hands",
	"feet"
]

const DECAL_SKIN_PARTS = [
	"torso",
	"l_upper_arm",
	"l_lower_arm",
	"r_upper_arm",
	"r_lower_arm"
]

var current_skin_color: Color = Color.WHITE
var current_skin_texture: Texture2D = preload("res://Assets/CharacterSystem/ModularCharacter/torsolegs.png")

var current_head_instance: Node3D = null
var current_hair_instance: Node3D = null
var current_glasses_instance: Node3D = null
var current_shirt_instance: Node3D = null
var current_pants_instance: Node3D = null
var current_shoe_instance: Node3D = null
var current_hat_instance: Node3D = null

var current_head_index: int = 0
var current_hair_base_scale: Vector3 = Vector3.ONE
var current_hair_index_stored: int = -1
var current_hair_color_stored: Color = Color.WHITE
var is_hat_equipped: bool = false

var current_shirt_model_index: int = 0
var current_pants_model_index: int = 0
var current_shoe_model_index: int = 0
var current_shirt_texture: Texture2D = null
var current_pants_texture: Texture2D = null
var current_shoe_texture: Texture2D = null

var current_glasses_offset: float = 0.0
var current_glasses_rim_color: Color = Color.BLACK
var current_glasses_lens_color: Color = Color(0.0, 0.0, 0.0, 0.608)

var is_ready: bool = false
func _ready() -> void:
	body_meshes = {
		"neck": neck, "torso": torso,
		"l_upper_arm": l_upper_arm, "l_lower_arm": l_lower_arm,
		"r_upper_arm": r_upper_arm, "r_lower_arm": r_lower_arm,
		"hands": hands, "thighs": thighs, "knee": knee, "shins": shins, "feet": feet,
	}
	is_ready = true
# ============================================================
# BODY / BLEND SHAPES
# ============================================================

var current_sex_blend: float = 0.0
var current_weight_blend: float = 0.0

func apply_sex_blend(value: float) -> void:
	current_sex_blend = value
	_apply_blend_to_all("Sex", value)

func apply_weight_blend(value: float) -> void:
	current_weight_blend = value
	_apply_blend_to_all("Weight", value)

func _apply_blend_to_all(shape_name: String, value: float) -> void:
	for mesh in body_meshes.values():
		_set_blend_shape(mesh, shape_name, value)
	for instance in [current_shirt_instance, current_pants_instance, current_shoe_instance]:
		if instance:
			var m := _find_first_mesh_instance(instance)
			if m:
				_set_blend_shape(m, shape_name, value)

func _apply_both_blends_to_mesh(mesh_instance: MeshInstance3D) -> void:
	_set_blend_shape(mesh_instance, "Sex", current_sex_blend)
	_set_blend_shape(mesh_instance, "Weight", current_weight_blend)

func _set_blend_shape(mesh_instance: MeshInstance3D, shape_name: String, value: float) -> void:
	var idx := mesh_instance.find_blend_shape_by_name(shape_name)
	if idx == -1:
		push_warning("Blend shape not found: " + shape_name + " on " + mesh_instance.name)
		return
	mesh_instance.set_blend_shape_value(idx, value)


# ============================================================
# HEAD
# ============================================================

func apply_head(index: int) -> void:
	current_head_index = index

	if current_head_instance:
		bone_attachment.remove_child(current_head_instance)
		current_head_instance.queue_free()
		current_head_instance = null

	var new_head: Node3D = CharacterParts.heads[index].instantiate()
	get_parent().add_child(new_head)
	new_head.reparent(bone_attachment)

	var marker_basis := head_marker.global_transform.basis.orthonormalized()
	new_head.global_transform = Transform3D(marker_basis, head_marker.global_transform.origin)

	current_head_instance = new_head
	await get_tree().process_frame
	_apply_skin_to_mesh_lookup()

	if current_hair_instance:
		_apply_hair_scale_compensation()

func get_current_face_mesh() -> MeshInstance3D:
	if current_head_instance == null:
		return null

	var face = current_head_instance.find_child("Face", true, false)


	return face as MeshInstance3D


# ============================================================
# HAIR (hat-aware)
# ============================================================

func apply_hair(index: int) -> void:
	current_hair_index_stored = index
	_instantiate_hair()

func apply_hair_color(color: Color) -> void:
	current_hair_color_stored = color
	if current_hair_instance:
		var hair_mesh := _find_first_mesh_instance(current_hair_instance)
		if hair_mesh:
			_set_albedo(hair_mesh, 0, color)
			_disable_culling(hair_mesh, 0)

func _instantiate_hair() -> void:
	if current_hair_index_stored == -1:
		return

	if current_hair_instance:
		bone_attachment.remove_child(current_hair_instance)
		current_hair_instance.queue_free()
		current_hair_instance = null

	var scene: PackedScene
	if is_hat_equipped:
		var category := CharacterParts.hair_category[current_hair_index_stored]
		scene = CharacterParts.hat_hair[category]
	else:
		scene = CharacterParts.hair[current_hair_index_stored]

	var new_hair: Node3D = scene.instantiate()
	get_parent().add_child(new_hair)
	new_hair.reparent(bone_attachment)

	var marker_basis := head_marker.global_transform.basis.orthonormalized()
	new_hair.global_transform = Transform3D(marker_basis, head_marker.global_transform.origin)

	current_hair_base_scale = new_hair.scale
	current_hair_instance = new_hair

	_apply_hair_scale_compensation()
	apply_hair_color(current_hair_color_stored)

func _apply_hair_scale_compensation() -> void:
	if current_hair_instance == null:
		return
	var x_multiplier := _get_hair_scale_for_current_head()
	var scale := current_hair_base_scale
	scale.x *= x_multiplier
	current_hair_instance.scale = scale

func _get_hair_scale_for_current_head() -> float:
	if current_head_index < 0 or current_head_index >= CharacterParts.head_hair_scale.size():
		return 1.0
	return CharacterParts.head_hair_scale[current_head_index]


# ============================================================
# HAT
# ============================================================

func apply_hat(index: int) -> void:
	if current_hat_instance:
		current_hat_instance.queue_free()
		current_hat_instance = null

	if index == 0:
		is_hat_equipped = false
	else:
		var new_hat: Node3D = CharacterClothes.hats[index].instantiate()
		get_parent().add_child(new_hat)
		new_hat.reparent(hat_slot)

		var marker_basis := head_marker.global_transform.basis.orthonormalized()
		new_hat.global_transform = Transform3D(marker_basis, head_marker.global_transform.origin)

		current_hat_instance = new_hat
		is_hat_equipped = true

	_instantiate_hair()


# ============================================================
# GLASSES
# ============================================================

func apply_glasses(index: int) -> void:
	if current_glasses_instance:
		bone_attachment.remove_child(current_glasses_instance)
		current_glasses_instance.queue_free()
		current_glasses_instance = null

	var new_glasses: Node3D = CharacterClothes.glasses[index].instantiate()
	get_parent().add_child(new_glasses)
	new_glasses.reparent(bone_attachment)

	var marker_basis := head_marker.global_transform.basis.orthonormalized()
	new_glasses.global_transform = Transform3D(marker_basis, head_marker.global_transform.origin)

	current_glasses_instance = new_glasses
	apply_glasses_vertical_offset(current_glasses_offset)
	apply_glasses_color(current_glasses_rim_color)
	apply_glasses_lens_color(current_glasses_lens_color)

func apply_glasses_color(color: Color) -> void:
	current_glasses_rim_color = color
	if current_glasses_instance:
		var m := _find_first_mesh_instance(current_glasses_instance)
		if m:
			_set_albedo(m, 0, color)

func apply_glasses_lens_color(color: Color) -> void:
	current_glasses_lens_color = color
	if current_glasses_instance:
		var m := _find_first_mesh_instance(current_glasses_instance)
		if m:
			_set_albedo_with_alpha(m, 1, color)

func apply_glasses_vertical_offset(offset: float) -> void:
	current_glasses_offset = offset
	if current_glasses_instance:
		current_glasses_instance.position.y = offset


# ============================================================
# SHIRT
# ============================================================

func apply_shirt_model(index: int) -> void:
	current_shirt_model_index = index
	if current_shirt_instance:
		current_shirt_instance.queue_free()
		current_shirt_instance = null

	var new_shirt: Node3D = CharacterClothes.shirt_models[index].instantiate()
	get_parent().add_child(new_shirt)
	new_shirt.reparent(shirt_slot, false)
	new_shirt.transform = Transform3D.IDENTITY

	var shirt_mesh := _find_first_mesh_instance(new_shirt)
	if shirt_mesh:
		shirt_mesh.skeleton = shirt_mesh.get_path_to(skeleton)
		_apply_both_blends_to_mesh(shirt_mesh)

	current_shirt_instance = new_shirt
	if current_shirt_texture:
		decals.set_texture("shirt_texture", current_shirt_texture)
	bake_shirt_decal()   # new mesh instance needs the live viewport texture attached
	_update_visibility("torso", "l_upper_arm", "r_upper_arm", "l_lower_arm", "r_lower_arm",
		CharacterClothes.SHIRT_HIDDEN_MESHES.get(current_shirt_model_index, []))

func apply_shirt_texture(texture: Texture2D) -> void:
	current_shirt_texture = texture
	if current_shirt_instance:
		var m := _find_first_mesh_instance(current_shirt_instance)
		if m:
			_set_albedo_texture(m, 0, texture)
			bake_shirt_decal()

func bake_shirt_decal() -> void:
	_bake_shirt_if_ready()

func _bake_shirt_if_ready() -> void:
	var shirt_mesh := get_shirt_mesh()
	if shirt_mesh:
		decals.bake_shirt(shirt_mesh)

# ============================================================
# PANTS (mesh + skin-tight variants)
# ============================================================

func apply_pants_model(index: int) -> void:
	current_pants_model_index = index

	if current_pants_instance:
		current_pants_instance.queue_free()
		current_pants_instance = null

	if not _is_tight_pants_style(index):
		for key in ["thighs", "knee", "shins"]:
			_apply_skin_to_mesh(body_meshes[key])

	if _is_tight_pants_style(index):
		_apply_tight_pants(index)
		return

	var new_pants: Node3D = CharacterClothes.pants_models[index].instantiate()
	get_parent().add_child(new_pants)
	new_pants.reparent(pants_slot, false)
	new_pants.transform = Transform3D.IDENTITY

	var pants_mesh := _find_first_mesh_instance(new_pants)
	if pants_mesh:
		pants_mesh.skeleton = pants_mesh.get_path_to(skeleton)
		_apply_both_blends_to_mesh(pants_mesh)
		_disable_culling_all_surfaces(pants_mesh)
		if current_pants_texture:
			_set_albedo_texture(pants_mesh, 0, current_pants_texture)

	current_pants_instance = new_pants
	_update_visibility("thighs", "knee", "shins", "", "",
		CharacterClothes.PANTS_HIDDEN_MESHES.get(current_pants_model_index, []))

func apply_pants_texture(texture: Texture2D) -> void:
	current_pants_texture = texture
	if _is_tight_pants_style(current_pants_model_index):
		_apply_tight_pants(current_pants_model_index)
		return
	if current_pants_instance:
		var m := _find_first_mesh_instance(current_pants_instance)
		if m:
			_set_albedo_texture(m, 0, texture)

func _apply_tight_pants(index: int) -> void:
	var style := index - CharacterClothes.pants_models.size()
	var affected: Array = CharacterClothes.TIGHT_PANTS_BODY_PARTS.get(style, [])

	for key in ["thighs", "knee", "shins"]:
		body_meshes[key].visible = true
		if key in affected and current_pants_texture:
			_set_albedo_texture(body_meshes[key], 0, current_pants_texture)
		elif key not in affected:
			_apply_skin_to_mesh(body_meshes[key])

func _is_tight_pants_style(index: int) -> bool:
	return index >= CharacterClothes.pants_models.size()


# ============================================================
# SHOES
# ============================================================

func apply_shoe_model(index: int) -> void:
	current_shoe_model_index = index

	if current_shoe_instance:
		current_shoe_instance.queue_free()
		current_shoe_instance = null

	var new_shoe: Node3D = CharacterClothes.shoe_models[index].instantiate()
	get_parent().add_child(new_shoe)
	new_shoe.reparent(shoe_slot, false)
	new_shoe.transform = Transform3D.IDENTITY

	var shoe_mesh := _find_first_mesh_instance(new_shoe)
	if shoe_mesh:
		shoe_mesh.skeleton = shoe_mesh.get_path_to(skeleton)
		_apply_both_blends_to_mesh(shoe_mesh)
		_disable_culling_all_surfaces(shoe_mesh)
		if current_shoe_texture:
			_set_albedo_texture(shoe_mesh, 0, current_shoe_texture)

	current_shoe_instance = new_shoe
	var hidden: Array = CharacterClothes.SHOES_HIDDEN_MESHES.get(current_shoe_model_index, [])
	body_meshes["feet"].visible = not ("feet" in hidden)

func apply_shoe_texture(texture: Texture2D) -> void:
	current_shoe_texture = texture
	if current_shoe_instance:
		var m := _find_first_mesh_instance(current_shoe_instance)
		if m:
			_set_albedo_texture(m, 0, texture)

func _update_visibility(k0: String, k1: String, k2: String, k3: String, k4: String, hidden: Array) -> void:
	for key in [k0, k1, k2, k3, k4]:
		if key != "" and body_meshes.has(key):
			body_meshes[key].visible = not (key in hidden)


# ============================================================
# SKIN
# ============================================================

func apply_skin_color(color: Color) -> void:
	current_skin_color = color

	# Normal skin meshes
	for key in SIMPLE_SKIN_PARTS:
		if body_meshes.has(key):
			_apply_skin_to_mesh(body_meshes[key])

	# Head
	_apply_skin_to_mesh_lookup()

func _apply_skin_to_mesh_lookup() -> void:
	if current_head_instance:
		var head_mesh := current_head_instance.find_child("Head", true, false) as MeshInstance3D
		if head_mesh:
			_apply_skin_to_mesh(head_mesh)

func _apply_skin_to_mesh(mesh_instance: MeshInstance3D, surface_index: int = 0) -> void:
	var mat := mesh_instance.get_surface_override_material(surface_index) as StandardMaterial3D
	if mat == null:
		mat = StandardMaterial3D.new()
		mesh_instance.set_surface_override_material(surface_index, mat)
	mat.albedo_texture = current_skin_texture
	mat.albedo_color = current_skin_color

func apply_decal_skin() -> void:
	decals.set_color("torso_skin", current_skin_color)
	decals.set_color("left_arm_skin", current_skin_color)
	decals.set_color("right_arm_skin", current_skin_color)
# ============================================================
# GENERIC PART INTERFACE — used by ColorEditor / TransformEditor
# Also what a face-texture bake, save system, etc. can rely on
# without knowing about individual body parts.
# ============================================================

func get_part_color(key: String) -> Color:
	match key:
		"skin": return current_skin_color
		"hair": return current_hair_color_stored
		"glasses": return current_glasses_rim_color
		"glasses_lens": return current_glasses_lens_color
		_: return Color.WHITE

func apply_part_color(key: String, color: Color) -> void:
	match key:
		"skin": apply_skin_color(color)
		"hair": apply_hair_color(color)
		"glasses": apply_glasses_color(color)
		"glasses_lens": apply_glasses_lens_color(color)

func get_part_transform(keys: Array) -> Dictionary:
	if keys.is_empty():
		return {}
	if keys[0] == "glasses":
		return {"position": Vector2(0, current_glasses_offset), "scale": 1.0, "rotation": 0.0}
	return {}

func apply_part_transform(keys: Array, saved: Dictionary) -> void:
	if keys.is_empty():
		return
	if keys[0] == "glasses":
		apply_glasses_vertical_offset(saved.get("position", Vector2.ZERO).y)

# ============================================================
# DECAL BAKE TARGETS — exposes the mesh instances DecalComponent
# needs, without DecalComponent knowing about body_meshes/instances.
# ============================================================

func get_torso_mesh() -> MeshInstance3D:
	return body_meshes.get("torso")

func get_left_arm_mesh() -> Array[MeshInstance3D]:
	return [body_meshes.get("l_upper_arm"), body_meshes.get("l_lower_arm")]

func get_right_arm_mesh() -> Array[MeshInstance3D]:
	return [body_meshes.get("r_upper_arm"), body_meshes.get("r_lower_arm")]

func get_shirt_mesh() -> MeshInstance3D:
	return _find_first_mesh_instance(current_shirt_instance) if current_shirt_instance else null
# ============================================================
# MATERIAL HELPERS
# ============================================================

func _set_albedo(mesh_instance: MeshInstance3D, surface_index: int, color: Color) -> void:
	var mat := mesh_instance.get_surface_override_material(surface_index) as StandardMaterial3D
	if mat == null:
		mat = StandardMaterial3D.new()
		mesh_instance.set_surface_override_material(surface_index, mat)
	mat.albedo_color = color

func _set_albedo_with_alpha(mesh_instance: MeshInstance3D, surface_index: int, color: Color) -> void:
	var mat := mesh_instance.get_surface_override_material(surface_index) as StandardMaterial3D
	if mat == null:
		mat = StandardMaterial3D.new()
		mesh_instance.set_surface_override_material(surface_index, mat)
	mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA if color.a < 1.0 else BaseMaterial3D.TRANSPARENCY_DISABLED
	mat.cull_mode = BaseMaterial3D.CULL_DISABLED
	mat.albedo_color = color

func _set_albedo_texture(mesh_instance: MeshInstance3D, surface_index: int, texture: Texture2D) -> void:
	var mat := mesh_instance.get_surface_override_material(surface_index) as StandardMaterial3D
	if mat == null:
		mat = StandardMaterial3D.new()
		mesh_instance.set_surface_override_material(surface_index, mat)
	mat.albedo_texture = texture
	mat.albedo_color = Color.WHITE

func _disable_culling(mesh_instance: MeshInstance3D, surface_index: int) -> void:
	var mat := mesh_instance.get_surface_override_material(surface_index) as StandardMaterial3D
	if mat == null:
		mat = StandardMaterial3D.new()
		mesh_instance.set_surface_override_material(surface_index, mat)
	mat.cull_mode = BaseMaterial3D.CULL_DISABLED

func _disable_culling_all_surfaces(mesh_instance: MeshInstance3D) -> void:
	for i in mesh_instance.get_surface_override_material_count():
		var mat := mesh_instance.get_surface_override_material(i) as StandardMaterial3D
		if mat == null:
			mat = StandardMaterial3D.new()
			mesh_instance.set_surface_override_material(i, mat)
		mat.cull_mode = BaseMaterial3D.CULL_DISABLED

func _find_first_mesh_instance(node: Node) -> MeshInstance3D:
	if node is MeshInstance3D:
		return node
	for child in node.get_children():
		var result := _find_first_mesh_instance(child)
		if result:
			return result
	return null
func hide_original_materials():
	for child in get_children():
		if child is MeshInstance3D:
			var mat := StandardMaterial3D.new()
			mat.albedo_color = Color(0,0,0,0)
			mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
			child.set_surface_override_material(0, mat)
