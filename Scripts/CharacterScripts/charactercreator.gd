extends Node
class_name CharacterCreator

@onready var character: Character = $Character
@onready var ui: CharacterCreatorUI = $CanvasLayer/UI
@onready var color_editor: ColorEditor = $ColorEditor
@onready var transform_editor: TransformEditor = $TransformEditor
@onready var style_editor: StyleCycleEditor = $StyleCycleEditor

enum Category {
	BODY, HEAD, HAIR, EYES, EYEBROWS, NOSE, MOUTH,
	FACIAL_HAIR, BEARD, MOUSTACHE, WRINKLE, GLASSES,
	MAKEUP, EYE_MAKEUP, CHEEK_MAKEUP, FACE_MAKEUP, PIERCINGS,
	CLOTHING, SHIRT, FRONT_LOGO, BACK_LOGO, PANTS, SHOES, HAT,
	TATTOO, FRONT_TATTOO, BACK_TATTOO, LEFT_TATTOO, RIGHT_TATTOO}

var character_data: CharacterData
var registry: Dictionary = {}
var mouth_options: Array = []


func _ready() -> void:
	start_new_character()

func start_new_character() -> void:
	character_data = CharacterData.new()
	character_data.character_name = "New Character"
	_finish_setup()

func load_character(data: CharacterData) -> void:
	character_data = data
	_finish_setup()

func _finish_setup() -> void:
	_build_mouth_options()
	registry = CategoryRegistry.build(character.mesh, character.face, character.decals, character_data, mouth_options)
	character.apply_data(character_data)
	ui.setup(self)

func _build_mouth_options() -> void:
	mouth_options.clear()
	for tex in CharacterParts.mouths:
		mouth_options.append({"texture": tex, "is_colored": false})
	for tex in CharacterParts.mouths_colored:
		mouth_options.append({"texture": tex, "is_colored": true})


# ============================================================
# CALLED BY UI — pure dispatch, no math, no domain knowledge
# ============================================================

func on_option_selected(cat: Category, index: int) -> void:
	registry[cat]["apply"].call(index)

func on_color_selected(cat: Category, color: Color, slot: int = 1) -> void:
	var entry: Dictionary = registry[cat]
	var target: Node = entry["color_target"]
	var part_key: String = entry["color_part_key"] if slot == 1 else entry["color_part_key_2"]
	var data_field: String = entry["data_field"] if slot == 1 else entry["data_field_2"]

	color_editor.apply(target, part_key, color, character_data, data_field)

	if entry.get("refresh_grid_on_color", false):
		ui.refresh_grid()

func on_style_cycle(cat: Category) -> void:
	style_editor.cycle(cat, character.mesh, character_data)

func on_body_sex(value: float) -> void:
	character_data.sex_blend = value
	character.mesh.apply_sex_blend(value)

func on_body_weight(value: float) -> void:
	character_data.weight_blend = value
	character.mesh.apply_weight_blend(value)

func on_nudge_position(cat: Category, delta: Vector2) -> void:
	var entry: Dictionary = registry[cat]
	transform_editor.nudge_position(entry.get("transform_target", character.face), entry["transform_keys"], delta, character_data)

func on_nudge_scale(cat: Category, delta: float) -> void:
	var entry: Dictionary = registry[cat]
	transform_editor.nudge_scale(entry.get("transform_target", character.face), entry["transform_keys"], delta, character_data)

func on_nudge_rotation(cat: Category, delta: float) -> void:
	var entry: Dictionary = registry[cat]
	transform_editor.nudge_rotation(entry.get("transform_target", character.face), entry["transform_keys"], delta, character_data)
