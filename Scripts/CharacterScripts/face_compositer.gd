extends Node
class_name FaceComponent

@onready var face_viewport: SubViewport = $FaceViewport
@onready var left_eye: Sprite2D = $FaceViewport/LeftEye
@onready var right_eye: Sprite2D = $FaceViewport/RightEye
@onready var left_eyebrow: Sprite2D = $FaceViewport/LeftEyeBrow
@onready var right_eyebrow: Sprite2D = $FaceViewport/RightEyeBrow
@onready var nose: Sprite2D = $FaceViewport/Nose
@onready var mouth: Sprite2D = $FaceViewport/Mouth
@onready var beard: Sprite2D = $FaceViewport/Beard
@onready var moustache: Sprite2D = $FaceViewport/Moustache
@onready var wrinkle: Sprite2D = $FaceViewport/Wrinkle
@onready var eye_makeup: Sprite2D = $FaceViewport/EyeMakeup
@onready var cheek_makeup: Sprite2D = $FaceViewport/CheekMakeup
@onready var face_makeup: Sprite2D = $FaceViewport/FaceMakeup
@onready var piercings: Sprite2D = $FaceViewport/Piercings

const VIEWPORT_SIZE := Vector2(256, 256)

const LEFT_EYE_POS   := Vector2(VIEWPORT_SIZE.x / 3.0, VIEWPORT_SIZE.y / 3.0 + 16)
const RIGHT_EYE_POS  := Vector2(VIEWPORT_SIZE.x * 2.0 / 3.0, VIEWPORT_SIZE.y / 3.0 + 16)
const LEFT_BROW_POS  := Vector2(VIEWPORT_SIZE.x / 3.0, VIEWPORT_SIZE.y / 3.0)
const RIGHT_BROW_POS := Vector2(VIEWPORT_SIZE.x * 2.0 / 3.0, VIEWPORT_SIZE.y / 3.0)
const NOSE_POS       := Vector2(VIEWPORT_SIZE.x / 2.0, VIEWPORT_SIZE.y / 2.0 + 16)
const MOUTH_POS      := Vector2(VIEWPORT_SIZE.x / 2.0, VIEWPORT_SIZE.y / 2.0 + 64)
const BEARD_POS      := Vector2(VIEWPORT_SIZE.x / 2.0, VIEWPORT_SIZE.y / 2.0)
const MOUSTACHE_POS  := Vector2(VIEWPORT_SIZE.x / 2.0, VIEWPORT_SIZE.y / 2.0 + 40)
const WRINKLE_POS    := Vector2(VIEWPORT_SIZE.x / 2.0, VIEWPORT_SIZE.y / 2.0 - 10)
const EYE_MAKEUP_POS := Vector2(VIEWPORT_SIZE.x / 2.0, VIEWPORT_SIZE.y / 2.0 - 10)
const CHEEK_MAKEUP_POS := Vector2(VIEWPORT_SIZE.x / 2.0, VIEWPORT_SIZE.y / 2.0)
const FACE_MAKEUP_POS  := Vector2(VIEWPORT_SIZE.x / 2.0, VIEWPORT_SIZE.y / 2.0)
const PIERCINGS_POS    := Vector2(VIEWPORT_SIZE.x / 2.0, VIEWPORT_SIZE.y / 2.0)

const COLOR_KEY_GROUPS := {
	"eyebrow": ["left_eyebrow", "right_eyebrow"],
}

const MIN_SCALE := SpriteLayerCompositor.MIN_SCALE
const MAX_SCALE := SpriteLayerCompositor.MAX_SCALE

var compositor := SpriteLayerCompositor.new()
var mouth_is_colored: bool = false
var _current_eye_texture: Texture2D = null

const BLINK_MIN_INTERVAL := 1.0
const BLINK_MAX_INTERVAL := 30.0
const BLINK_CLOSED_DURATION := 0.2
const BLINK_MIN_COUNT := 1
const BLINK_MAX_COUNT := 3
const BLINK_GAP_BETWEEN := 0.12

var is_ready: bool = false

func _ready() -> void:

	face_viewport.render_target_update_mode = SubViewport.UPDATE_ALWAYS

	right_eye.flip_h = true
	right_eyebrow.flip_h = true

	reset_default_positions()

	compositor.setup(
		face_viewport,
		{
			"left_eye": left_eye,
			"right_eye": right_eye,
			"left_eyebrow": left_eyebrow,
			"right_eyebrow": right_eyebrow,
			"nose": nose,
			"mouth": mouth,
			"beard": beard,
			"moustache": moustache,
			"wrinkle": wrinkle,
			"eye_makeup": eye_makeup,
			"cheek_makeup": cheek_makeup,
			"face_makeup": face_makeup,
			"piercings": piercings,
		},
		VIEWPORT_SIZE,
		COLOR_KEY_GROUPS
	)

	await get_tree().process_frame
	is_ready = true
func reset_default_positions() -> void:
	left_eye.position = LEFT_EYE_POS
	right_eye.position = RIGHT_EYE_POS
	
	left_eyebrow.position = LEFT_BROW_POS
	right_eyebrow.position = RIGHT_BROW_POS
	
	nose.position = NOSE_POS
	mouth.position = MOUTH_POS
	
	beard.position = BEARD_POS
	moustache.position = MOUSTACHE_POS
	
	wrinkle.position = WRINKLE_POS
	
	eye_makeup.position = EYE_MAKEUP_POS
	cheek_makeup.position = CHEEK_MAKEUP_POS
	face_makeup.position = FACE_MAKEUP_POS
	piercings.position = PIERCINGS_POS

# ============================================================
# THIN PASS-THROUGH — same public surface as before, so Character /
# CategoryRegistry / ColorEditor / TransformEditor need zero changes
# ============================================================

func set_texture(part_key: String, texture: Texture2D) -> void:
	compositor.set_texture(part_key, texture)

func set_color(part_key: String, color: Color) -> void:
	compositor.set_color(part_key, color)

func get_sprite(part_key: String) -> Sprite2D:
	return compositor.get_sprite(part_key)

func get_part_color(key: String) -> Color:
	return compositor.get_part_color(key)

func apply_part_color(key: String, color: Color) -> void:
	if key == "mouth":
		set_color("mouth", color if mouth_is_colored else Color.WHITE)
		return
	compositor.apply_part_color(key, color)

func get_part_transform(keys: Array) -> Dictionary:
	return compositor.get_part_transform(keys)

func apply_part_transform(keys: Array, saved: Dictionary) -> void:
	compositor.apply_part_transform(keys, saved)


# ============================================================
# FACE-SPECIFIC BEHAVIOR — the part that genuinely doesn't generalize
# ============================================================

func apply_data(data: CharacterData) -> void:
	reset_default_positions()
	for key in compositor.layers.keys():
		var saved := data.get_part_transform(key)

		if not saved.is_empty():
			apply_part_transform([key], saved)

	set_eye_texture(CharacterParts.eyes[data.eye_index])

	set_texture("left_eyebrow", CharacterParts.eyebrows[data.eyebrow_index])
	set_texture("right_eyebrow", CharacterParts.eyebrows[data.eyebrow_index])
	set_color("left_eyebrow", data.eyebrow_color)
	set_color("right_eyebrow", data.eyebrow_color)

	set_texture("nose", CharacterParts.noses[data.nose_index])
	set_mouth(data.get_mouth_texture(), data.mouth_is_colored, data.mouth_color)

	set_texture("beard", CharacterParts.beards[data.beard_index])
	set_color("beard", data.beard_color)
	set_texture("moustache", CharacterParts.moustaches[data.moustache_index])
	set_color("moustache", data.moustache_color)
	set_texture("wrinkle", CharacterParts.wrinkles[data.wrinkle_index])
	set_color("wrinkle", data.wrinkle_color)

	set_texture("eye_makeup", CharacterParts.eye_makeup[data.eye_makeup_index])
	set_color("eye_makeup", data.eye_makeup_color)
	set_texture("cheek_makeup", CharacterParts.cheek_makeup[data.cheek_makeup_index])
	set_color("cheek_makeup", data.cheek_makeup_color)
	set_texture("face_makeup", CharacterParts.face_makeup[data.face_makeup_index])
	set_color("face_makeup", data.face_makeup_color)
	set_texture("piercings", CharacterParts.piercings[data.piercings_index])
	set_color("piercings", data.piercings_color)

	for key in compositor.layers.keys():
		var saved := data.get_part_transform(key)
		if not saved.is_empty():
			apply_part_transform([key], saved)

func set_eye_texture(texture: Texture2D) -> void:
	_current_eye_texture = texture
	set_texture("left_eye", texture)
	set_texture("right_eye", texture)

func set_mouth(texture: Texture2D, is_colored: bool, color: Color) -> void:
	mouth_is_colored = is_colored
	set_texture("mouth", texture)
	set_color("mouth", color if is_colored else Color.WHITE)

func apply_face_texture(mesh: MeshComponent) -> void:
	var face_mesh := mesh.get_current_face_mesh()


	if face_mesh == null:
		push_warning("No face mesh found")
		return

	# Bake this compositor's viewport onto the face mesh.
	compositor.bake_onto(mesh.get_current_face_mesh(), 0, true)  


# ============================================================
# BLINKING — cosmetic idle behavior, purely face-specific
# ============================================================

func start_blinking() -> void:
	_schedule_next_blink()

func _schedule_next_blink() -> void:
	var wait_time := randf_range(BLINK_MIN_INTERVAL, BLINK_MAX_INTERVAL)
	await get_tree().create_timer(wait_time).timeout
	await _do_blink_sequence()
	_schedule_next_blink()

func _do_blink_sequence() -> void:
	var blink_count := randi_range(BLINK_MIN_COUNT, BLINK_MAX_COUNT)
	for i in blink_count:
		set_texture("left_eye", CharacterParts.blink_eye)
		set_texture("right_eye", CharacterParts.blink_eye)
		await get_tree().create_timer(BLINK_CLOSED_DURATION).timeout
		set_texture("left_eye", _current_eye_texture)
		set_texture("right_eye", _current_eye_texture)
		if i < blink_count - 1:
			await get_tree().create_timer(BLINK_GAP_BETWEEN).timeout
