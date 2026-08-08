extends Resource
class_name CharacterData

@export var character_name: String = ""

@export var sex_blend: float = 0.0   # 0.0 = male, 1.0 = female
@export var weight_blend: float = 0.0   # -1.0 to 1.0, 0.0 = default


@export var head_index: int = 0
@export var hair_index: int = 8
@export var eye_index: int = 10
@export var eyebrow_index: int = 2
@export var nose_index: int = 9
@export var mouth_index: int = 1
@export var beard_index: int = 0
@export var moustache_index: int = 0
@export var wrinkle_index: int = 0
@export var glasses_index: int = 0

@export var eye_makeup_index: int = 0
@export var cheek_makeup_index: int = 0

@export var face_makeup_index: int = 0
@export var piercings_index: int = 0

@export var shirt_index: int = 0
@export var pants_index: int = 0
@export var shoe_index: int = 0
@export var sleeve_state: int = 0   # 0 = long, 1 = short, 2 = sleeveless

@export var shirt_model_index: int = 0
@export var pants_model_index: int = 0
@export var hat_model_index: int = 0
@export var shoe_model_index: int = 0

@export var glasses_vertical_offset: float = 0.0

@export var front_tattoo_index: int = 0
@export var back_tattoo_index: int = 0
@export var left_tattoo_index: int = 0
@export var right_tattoo_index: int = 0

@export var front_logo_index: int = 0
@export var back_logo_index: int = 0


@export var skin_color: Color = Color(1.0, 0.783, 0.648, 1.0)
@export var hair_color: Color = Color(0.24, 0.09, 0.019, 1.0)
@export var eyebrow_color: Color = Color(0.24, 0.09, 0.019, 1.0)
@export var beard_color: Color = Color(0.24, 0.09, 0.019, 1.0)
@export var moustache_color: Color = Color(0.24, 0.09, 0.019, 1.0)

@export var mouth_color: Color = Color(0.9, 0.6, 0.65)
@export var mouth_is_colored: bool = false

@export var wrinkle_color: Color = Color(0,0,0,.5)

@export var glasses_color: Color = Color.BLACK
@export var glasses_lens_color: Color = Color(0.0, 0.0, 0.0, 0.608)

@export var eye_makeup_color: Color = Color(0.0, 0.0, 0.0, 0.596)
@export var cheek_makeup_color: Color = Color(0.46, 0.005, 0.164, 0.741)
@export var face_makeup_color: Color = Color.WHITE
@export var piercings_color: Color = Color.GOLD


@export var part_transforms: Dictionary = {}   # part_key -> {"position": Vector2, "scale": float, "rotation": float}

func get_part_transform(part_key: String) -> Dictionary:
	return part_transforms.get(part_key, {})

func set_part_transform(part_key: String, position: Vector2, scale: float, rotation: float) -> void:
	part_transforms[part_key] = {"position": position, "scale": scale, "rotation": rotation}

# CharacterData.gd
func get_mouth_texture() -> Texture2D:
	if mouth_is_colored:
		var colored_index := mouth_index - CharacterParts.mouths.size()
		return CharacterParts.mouths_colored[colored_index]
	return CharacterParts.mouths[mouth_index]
