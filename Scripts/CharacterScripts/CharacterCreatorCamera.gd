extends Camera3D
class_name CharacterCreatorCamera

@export var default_position: Vector3 = Vector3(0.0, 1.489, 0.64)

@export var default_rotation_degrees: Vector3 = Vector3.ZERO

@export var wide_shot_position: Vector3 = Vector3(0.0, 3.6, 7.7)


@export var wide_shot_rotation_degrees: Vector3 = Vector3.ZERO


@export var pant_shot_position: Vector3 = Vector3(0.0, 3.8, 5.0)

@export var shoe_shot_position: Vector3 = Vector3(0, 1.0, 3.5)

@export var tween_duration: float = 0.35

var _current_tween: Tween = null

func _ready() -> void:
	global_position = wide_shot_position

func go_to_default() -> void:
	_tween_to(default_position, default_rotation_degrees)

func go_to_wide_shot() -> void:
	_tween_to(wide_shot_position, wide_shot_rotation_degrees)

func _tween_to(target_pos: Vector3, target_rot_deg: Vector3) -> void:
	if _current_tween and _current_tween.is_valid():
		_current_tween.kill()

	_current_tween = create_tween()
	_current_tween.set_parallel(true)
	_current_tween.tween_property(self, "position", target_pos, tween_duration) \
		.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	_current_tween.tween_property(self, "rotation_degrees", target_rot_deg, tween_duration) \
		.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
