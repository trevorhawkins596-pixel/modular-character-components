extends Control
class_name CharacterCreatorUI

var creator: CharacterCreator

@onready var body_button: TextureButton = $TopBar/BodyButton
@onready var head_button: TextureButton = $TopBar/HeadButton
@onready var hair_button: TextureButton = $TopBar/HairButton
@onready var eyes_button: TextureButton = $TopBar/EyesButton
@onready var eyebrow_button: TextureButton = $TopBar/EyebrowButton
@onready var nose_button: TextureButton = $TopBar/NoseButton
@onready var mouth_button: TextureButton = $TopBar/MouthButton
@onready var facial_hair_button: TextureButton = $TopBar/FacialHairButton
@onready var clothing_button: TextureButton = $TopBar/ClothingButton
@onready var makeup_button: TextureButton = $TopBar/MakeupButton
@onready var tattoo_button: TextureButton = $TopBar/TattooButton


@onready var body_panel: VBoxContainer = $BodyPanel
@onready var male_button: Button = $BodyPanel/GenderRow/MaleButton
@onready var female_button: Button = $BodyPanel/GenderRow/FemaleButton
@onready var weight_slider: HSlider = $BodyPanel/WeightSlider

@onready var sub_bar: HBoxContainer = $SubBar
@onready var options_grid: GridContainer = $LeftPanel/CenterContainer/OptionsGrid
@onready var transform_panel: GridContainer = $RightPanel/TransformPanel
@onready var color_panel: VBoxContainer = $RightPanel/ColorPanel

@onready var up_button: TextureButton = $RightPanel/TransformPanel/UpButton
@onready var down_button: TextureButton = $RightPanel/TransformPanel/DownButton
@onready var in_button: TextureButton = $RightPanel/TransformPanel/InButton
@onready var out_button: TextureButton = $RightPanel/TransformPanel/OutButton
@onready var clockwise_button: TextureButton = $RightPanel/TransformPanel/ClockwiseButton
@onready var counter_clockwise_button: TextureButton = $RightPanel/TransformPanel/CounterClockwiseButton
@onready var shrink_button: TextureButton = $RightPanel/TransformPanel/ShrinkButton
@onready var enlarge_button: TextureButton = $RightPanel/TransformPanel/EnlargeButton
@onready var sleeve_button: TextureButton = $RightPanel/TransformPanel/SleeveButton

@onready var creator_camera: CharacterCreatorCamera = $"../../CreatorCamera"

const SWATCH_SIZE := Vector2(60, 60)
const COLOR_PANEL_COLUMNS := 4
const VIEWPORT_SIZE := Vector2(256, 256)
const POSITION_STEP := 2.0
const SCALE_STEP := 0.05
const ROTATION_STEP := 5.0

const WIDE_SHOT_CATEGORIES := [
	CharacterCreator.Category.BODY, CharacterCreator.Category.CLOTHING,
	CharacterCreator.Category.SHIRT, CharacterCreator.Category.FRONT_LOGO,
	CharacterCreator.Category.BACK_LOGO, CharacterCreator.Category.PANTS,
	CharacterCreator.Category.SHOES, CharacterCreator.Category.HAT,
	CharacterCreator.Category.TATTOO, CharacterCreator.Category.FRONT_TATTOO,
	CharacterCreator.Category.BACK_TATTOO,
	CharacterCreator.Category.LEFT_TATTOO, CharacterCreator.Category.RIGHT_TATTOO,
	
]

const THUMB_SIZE := {
	CharacterCreator.Category.HAIR: Vector2(256, 256),
	CharacterCreator.Category.EYES: Vector2(160, 160),
	CharacterCreator.Category.EYEBROWS: Vector2(160, 160),
	CharacterCreator.Category.NOSE: Vector2(160, 160),
	CharacterCreator.Category.MOUTH: Vector2(160, 160),
	CharacterCreator.Category.MOUSTACHE: Vector2(160, 160),
	CharacterCreator.Category.BEARD: Vector2(160, 160),
	CharacterCreator.Category.WRINKLE: Vector2(160, 160),
	CharacterCreator.Category.GLASSES: Vector2(256, 256),
	CharacterCreator.Category.EYE_MAKEUP: Vector2(160, 160),
	CharacterCreator.Category.CHEEK_MAKEUP: Vector2(160, 160),
	CharacterCreator.Category.FACE_MAKEUP: Vector2(160, 160),
	CharacterCreator.Category.PIERCINGS: Vector2(160, 160),
}
const DEFAULT_THUMB_SIZE := Vector2(64, 64)

const GRID_COLUMNS := {
	CharacterCreator.Category.HAIR: 2,
	CharacterCreator.Category.MOUTH: 3,
	CharacterCreator.Category.MOUSTACHE: 3,
	CharacterCreator.Category.BEARD: 3,
	CharacterCreator.Category.WRINKLE: 3,
	CharacterCreator.Category.GLASSES: 2,
}
const DEFAULT_COLUMNS := 3

const TINT_BLACK_CATEGORIES := [
	CharacterCreator.Category.EYEBROWS, CharacterCreator.Category.BEARD,
	CharacterCreator.Category.MOUSTACHE, CharacterCreator.Category.WRINKLE,
]

var current_category: CharacterCreator.Category = CharacterCreator.Category.HEAD


func setup(p_creator: CharacterCreator) -> void:
	creator = p_creator
	_connect_top_bar()
	_connect_transform_buttons()
	_connect_body_controls()
	_select_category(CharacterCreator.Category.BODY)


func _connect_body_controls() -> void:
	male_button.pressed.connect(func(): creator.on_body_sex(0.0))
	female_button.pressed.connect(func(): creator.on_body_sex(1.0))

	weight_slider.min_value = -0.5
	weight_slider.max_value = 0.5
	weight_slider.step = 0.05
	weight_slider.value = 0.0
	weight_slider.value_changed.connect(creator.on_body_weight)


func _connect_top_bar() -> void:
	body_button.pressed.connect(_on_top_bar_pressed.bind(CharacterCreator.Category.BODY))
	head_button.pressed.connect(_on_top_bar_pressed.bind(CharacterCreator.Category.HEAD))
	hair_button.pressed.connect(_on_top_bar_pressed.bind(CharacterCreator.Category.HAIR))
	eyes_button.pressed.connect(_on_top_bar_pressed.bind(CharacterCreator.Category.EYES))
	eyebrow_button.pressed.connect(_on_top_bar_pressed.bind(CharacterCreator.Category.EYEBROWS))
	nose_button.pressed.connect(_on_top_bar_pressed.bind(CharacterCreator.Category.NOSE))
	mouth_button.pressed.connect(_on_top_bar_pressed.bind(CharacterCreator.Category.MOUTH))
	facial_hair_button.pressed.connect(_on_top_bar_pressed.bind(CharacterCreator.Category.FACIAL_HAIR))
	clothing_button.pressed.connect(_on_top_bar_pressed.bind(CharacterCreator.Category.CLOTHING))
	makeup_button.pressed.connect(_on_top_bar_pressed.bind(CharacterCreator.Category.MAKEUP))
	tattoo_button.pressed.connect(_on_top_bar_pressed.bind(CharacterCreator.Category.TATTOO))


func _on_top_bar_pressed(cat: CharacterCreator.Category) -> void:
	if cat == CharacterCreator.Category.BODY:
		_select_category(cat)
		return

	var data: Dictionary = creator.registry[cat]
	if data.has("sub_categories"):
		_show_sub_bar(data["sub_categories"])
		_select_category(data["sub_categories"][0])
	else:
		_hide_sub_bar()
		_select_category(cat)


func _show_sub_bar(sub_cats: Array) -> void:
	for child in sub_bar.get_children():
		child.queue_free()
	for cat in sub_cats:
		var btn := Button.new()
		btn.text = CharacterCreator.Category.keys()[cat]
		btn.pressed.connect(_select_category.bind(cat))
		sub_bar.add_child(btn)
	sub_bar.visible = true


func _hide_sub_bar() -> void:
	sub_bar.visible = false
	for child in sub_bar.get_children():
		child.queue_free()


func _select_category(cat: CharacterCreator.Category) -> void:
	current_category = cat

	if cat == CharacterCreator.Category.BODY:
		options_grid.get_parent().visible = false
		transform_panel.visible = false
		color_panel.visible = false
		body_panel.visible = true
		_update_camera(cat)
		return

	body_panel.visible = false
	options_grid.get_parent().visible = true
	refresh_grid()
	_update_transform_panel()
	_populate_color_panel()
	_update_camera(cat)


func _update_camera(cat: CharacterCreator.Category) -> void:
	if cat in WIDE_SHOT_CATEGORIES:
		creator_camera.go_to_wide_shot()
	else:
		creator_camera.go_to_default()


# ============================================================
# OPTIONS GRID
# ============================================================

func refresh_grid() -> void:
	for child in options_grid.get_children():
		child.queue_free()

	options_grid.columns = GRID_COLUMNS.get(current_category, DEFAULT_COLUMNS)
	var thumb_size: Vector2 = THUMB_SIZE.get(current_category, DEFAULT_THUMB_SIZE)

	var data: Dictionary = creator.registry[current_category]
	var options: Array = data["options"]

	for i in options.size():
		var option = options[i]
		var texture: Texture2D = null
		var is_colored_mouth := false

		if option is Texture2D:
			texture = option
		elif option is Dictionary and option.has("texture"):
			texture = option["texture"]
			if current_category == CharacterCreator.Category.MOUTH:
				is_colored_mouth = option.get("is_colored", false)

		var thumb_button: BaseButton

		if texture:
			var tex_btn := TextureButton.new()
			tex_btn.texture_normal = texture
			tex_btn.ignore_texture_size = true
			tex_btn.custom_minimum_size = thumb_size
			tex_btn.stretch_mode = TextureButton.STRETCH_KEEP_ASPECT_CENTERED
			tex_btn.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST

			if current_category in TINT_BLACK_CATEGORIES:
				tex_btn.modulate = Color.BLACK
			elif is_colored_mouth:
				tex_btn.modulate = creator.character_data.mouth_color
			elif data.get("tint_thumbnails", false):
				var tint_source: String = data.get("tint_source", "")
				if tint_source != "" and tint_source in creator.character_data:
					tex_btn.modulate = creator.character_data.get(tint_source)

			thumb_button = tex_btn
		else:
			var btn := Button.new()
			btn.text = "%s %d" % [CharacterCreator.Category.keys()[current_category], i + 1]
			btn.custom_minimum_size = thumb_size
			thumb_button = btn

		thumb_button.pressed.connect(func(): creator.on_option_selected(current_category, i))
		options_grid.add_child(thumb_button)


# ============================================================
# COLOR PALETTE
# ============================================================

func _populate_color_panel() -> void:
	for child in color_panel.get_children():
		child.queue_free()

	var data: Dictionary = creator.registry[current_category]
	var palette_key: String = data.get("palette_key", "")

	if palette_key == "":
		color_panel.visible = false
		return

	color_panel.visible = true
	_add_palette_section(palette_key, 1, data.get("palette_label", ""))

	var palette_key_2: String = data.get("palette_key_2", "")
	if palette_key_2 != "":
		_add_palette_section(palette_key_2, 2, data.get("palette_label_2", ""))


func _add_palette_section(palette_key: String, slot: int, label_text: String) -> void:
	if label_text != "":
		var label := Label.new()
		label.text = label_text
		color_panel.add_child(label)

	var grid := GridContainer.new()
	grid.columns = COLOR_PANEL_COLUMNS

	for color in CharacterPalettes.get_palette(palette_key):
		var swatch := ColorRect.new()
		swatch.color = color
		swatch.custom_minimum_size = SWATCH_SIZE
		swatch.mouse_filter = Control.MOUSE_FILTER_IGNORE

		var btn := Button.new()
		btn.custom_minimum_size = SWATCH_SIZE
		btn.flat = true
		btn.add_child(swatch)

		btn.pressed.connect(func(): creator.on_color_selected(current_category, color, slot))
		grid.add_child(btn)

	color_panel.add_child(grid)


# ============================================================
# TRANSFORM BUTTONS
# ============================================================

func _connect_transform_buttons() -> void:
	up_button.pressed.connect(func(): creator.on_nudge_position(current_category, Vector2(0, -POSITION_STEP)))
	down_button.pressed.connect(func(): creator.on_nudge_position(current_category, Vector2(0, POSITION_STEP)))
	in_button.pressed.connect(func(): creator.on_nudge_position(current_category, Vector2(POSITION_STEP, 0)))
	out_button.pressed.connect(func(): creator.on_nudge_position(current_category, Vector2(-POSITION_STEP, 0)))
	shrink_button.pressed.connect(func(): creator.on_nudge_scale(current_category, -SCALE_STEP))
	enlarge_button.pressed.connect(func(): creator.on_nudge_scale(current_category, SCALE_STEP))
	clockwise_button.pressed.connect(func(): creator.on_nudge_rotation(current_category, ROTATION_STEP))
	counter_clockwise_button.pressed.connect(func(): creator.on_nudge_rotation(current_category, -ROTATION_STEP))
	sleeve_button.pressed.connect(func(): creator.on_style_cycle(current_category))


func _update_transform_panel() -> void:
	var data: Dictionary = creator.registry[current_category]
	var ops: Array = data.get("allowed_ops", [])
	transform_panel.visible = ops.size() > 0

	up_button.visible = "position" in ops or "position_y" in ops
	down_button.visible = "position" in ops or "position_y" in ops
	in_button.visible = "position" in ops
	out_button.visible = "position" in ops
	shrink_button.visible = "scale" in ops
	enlarge_button.visible = "scale" in ops
	clockwise_button.visible = "rotation" in ops
	counter_clockwise_button.visible = "rotation" in ops
	sleeve_button.visible = "style_cycle" in ops
