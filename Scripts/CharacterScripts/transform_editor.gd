extends Node
class_name TransformEditor

## Computes the new position/scale/rotation and pushes it through the
## shared get_part_transform / apply_part_transform interface. Works
## identically whether the target is a 2D face sprite or a 3D mesh node.

func nudge_position(target: Node, keys: Array, delta: Vector2, character_data: CharacterData) -> void:
	if keys.is_empty():
		return
	var current: Dictionary = target.get_part_transform(keys)
	var new_position: Vector2 = current.get("position", Vector2.ZERO) + delta
	_commit(target, keys, new_position, current.get("scale", 1.0), current.get("rotation", 0.0), character_data)

func nudge_scale(target: Node, keys: Array, delta: float, character_data: CharacterData) -> void:
	if keys.is_empty():
		return
	var current: Dictionary = target.get_part_transform(keys)
	var new_scale: float = clampf(current.get("scale", 1.0) + delta, FaceComponent.MIN_SCALE, FaceComponent.MAX_SCALE)
	_commit(target, keys, current.get("position", Vector2.ZERO), new_scale, current.get("rotation", 0.0), character_data)

func nudge_rotation(target: Node, keys: Array, delta: float, character_data: CharacterData) -> void:
	if keys.is_empty():
		return
	var current: Dictionary = target.get_part_transform(keys)
	var new_rotation: float = current.get("rotation", 0.0) + delta
	_commit(target, keys, current.get("position", Vector2.ZERO), current.get("scale", 1.0), new_rotation, character_data)

func _commit(target: Node, keys: Array, position: Vector2, scale: float, rotation: float, character_data: CharacterData) -> void:
	var t := {"position": position, "scale": scale, "rotation": rotation}
	target.apply_part_transform(keys, t)
	character_data.set_part_transform(keys[0], position, scale, rotation)
