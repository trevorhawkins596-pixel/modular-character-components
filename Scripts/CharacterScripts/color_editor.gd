extends Node
class_name ColorEditor

## Applies a color to whichever component owns the part, and persists it
## to CharacterData. Never branches on category or component type — the
## registry decides the target, this just calls the shared interface.

func apply(target: Node, part_key: String, color: Color, character_data: CharacterData, data_field: String) -> void:
	target.apply_part_color(part_key, color)
	character_data.set(data_field, color)
