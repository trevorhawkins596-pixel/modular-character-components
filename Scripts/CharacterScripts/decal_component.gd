extends Node
class_name DecalComponent

@onready var torso_viewport: SubViewport = $TorsoViewPort
@onready var left_arm_viewport: SubViewport = $LeftArmViewPort
@onready var right_arm_viewport: SubViewport = $RightArmViewport
@onready var shirt_viewport: SubViewport = $ShirtViewPort

@onready var torso_skin: Sprite2D = $TorsoViewPort/TorsoSkin
@onready var front_torso_tattoo: Sprite2D = $TorsoViewPort/FrontTorsoTattoo
@onready var back_torso_tattoo: Sprite2D = $TorsoViewPort/BackTorsoTattoo

@onready var left_arm_skin: Sprite2D = $LeftArmViewPort/LeftArmSkin
@onready var left_arm_tattoo: Sprite2D = $LeftArmViewPort/LeftArmTattoo

@onready var right_arm_skin: Sprite2D = $RightArmViewport/RightArmSkin
@onready var right_arm_tattoo: Sprite2D = $RightArmViewport/RightArmTattoo

@onready var shirt_texture: Sprite2D = $ShirtViewPort/ShirtTexture
@onready var front_logo: Sprite2D = $ShirtViewPort/FrontLogo
@onready var back_logo: Sprite2D = $ShirtViewPort/BackLogo

const TORSO_SIZE := Vector2(512, 384)
const ARM_SIZE := Vector2(256, 256)
const SHIRT_SIZE := Vector2(512, 384)

var is_ready := false

var torso := SpriteLayerCompositor.new()
var left_arm := SpriteLayerCompositor.new()
var right_arm := SpriteLayerCompositor.new()
var shirt := SpriteLayerCompositor.new()

# Which compositor owns each logical part key, so callers never need to
# know the group split.
var _key_to_group: Dictionary = {}


func _ready() -> void:
	torso_viewport.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	left_arm_viewport.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	right_arm_viewport.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	shirt_viewport.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	torso.setup(torso_viewport, {
		"torso_skin": torso_skin,
		"front_torso_tattoo": front_torso_tattoo,
		"back_torso_tattoo": back_torso_tattoo,
	}, TORSO_SIZE)

	left_arm.setup(left_arm_viewport, {
		"left_arm_skin": left_arm_skin,
		"left_arm_tattoo": left_arm_tattoo,
	}, ARM_SIZE)

	right_arm.setup(right_arm_viewport, {
		"right_arm_skin": right_arm_skin,
		"right_arm_tattoo": right_arm_tattoo,
	}, ARM_SIZE)

	shirt.setup(shirt_viewport, {
		"shirt_texture": shirt_texture,
		"front_logo": front_logo,
		"back_logo": back_logo,
	}, SHIRT_SIZE)

	for key in torso.layers: _key_to_group[key] = torso
	for key in left_arm.layers: _key_to_group[key] = left_arm
	for key in right_arm.layers: _key_to_group[key] = right_arm
	for key in shirt.layers: _key_to_group[key] = shirt

	await get_tree().process_frame
	torso_skin.position = TORSO_SIZE / 2.0
	front_torso_tattoo.position = TORSO_SIZE / 2.0 - Vector2(128, 0)
	back_torso_tattoo.position = TORSO_SIZE / 2.0 + Vector2(128, 0)
	left_arm_skin.position = ARM_SIZE / 2.0
	left_arm_tattoo.position = Vector2(128, 512)
	right_arm_skin.position = ARM_SIZE / 2.0
	right_arm_tattoo.position = Vector2(54, 58)
	shirt_texture.position = SHIRT_SIZE / 2.0
	front_logo.position = SHIRT_SIZE / 2.0 - Vector2(128, 0)
	back_logo.position = SHIRT_SIZE / 2.0 + Vector2(128, 0)

	is_ready = true
# ============================================================
# GENERIC ACCESS — routes to the correct compositor automatically
# ============================================================

func set_texture(key: String, texture: Texture2D) -> void:
	if _key_to_group.has(key):
		_key_to_group[key].set_texture(key, texture)

func set_color(key: String, color: Color) -> void:
	if _key_to_group.has(key):
		_key_to_group[key].set_color(key, color)

func get_sprite(key: String) -> Sprite2D:
	return _key_to_group[key].get_sprite(key) if _key_to_group.has(key) else null

func get_part_color(key: String) -> Color:
	return _key_to_group[key].get_part_color(key) if _key_to_group.has(key) else Color.WHITE

func apply_part_color(key: String, color: Color) -> void:
	if _key_to_group.has(key):
		_key_to_group[key].apply_part_color(key, color)

func get_part_transform(keys: Array) -> Dictionary:
	if keys.is_empty() or not _key_to_group.has(keys[0]):
		return {}
	return _key_to_group[keys[0]].get_part_transform(keys)

func apply_part_transform(keys: Array, saved: Dictionary) -> void:
	if keys.is_empty() or not _key_to_group.has(keys[0]):
		return
	_key_to_group[keys[0]].apply_part_transform(keys, saved)

func apply_saved_transforms(data: CharacterData) -> void:
	for key in _key_to_group.keys():
		var saved := data.get_part_transform(key)
		if not saved.is_empty():
			apply_part_transform([key], saved)
# ============================================================
# BAKE — call once per equipped mesh target after texture/color changes settle
# ============================================================

func bake_torso(mesh: MeshInstance3D) -> void: torso.bake_onto(mesh)

func bake_left_arm(meshes: Array[MeshInstance3D]) -> void:
	for m in meshes:
		if m:
			left_arm.bake_onto(m)

func bake_right_arm(meshes: Array[MeshInstance3D]) -> void:
	for m in meshes:
		if m:
			right_arm.bake_onto(m)

func bake_shirt(mesh: MeshInstance3D) -> void: shirt.bake_onto(mesh)
