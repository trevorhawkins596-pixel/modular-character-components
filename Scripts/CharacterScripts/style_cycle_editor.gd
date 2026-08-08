extends Node
class_name StyleCycleEditor

## Model-cycling only applies to mesh-backed clothing. No face equivalent
## exists, so this stays honestly mesh-only instead of pretending to be generic.

func cycle(cat: CharacterCreator.Category, mesh: MeshComponent, character_data: CharacterData) -> void:
	match cat:
		CharacterCreator.Category.SHIRT:
			var next := (character_data.shirt_model_index + 1) % CharacterClothes.shirt_models.size()
			character_data.shirt_model_index = next
			mesh.apply_shirt_model(next)
		CharacterCreator.Category.PANTS:
			var total := CharacterClothes.pants_models.size() + CharacterClothes.TIGHT_PANTS_BODY_PARTS.size()
			var next := (character_data.pants_model_index + 1) % total
			character_data.pants_model_index = next
			mesh.apply_pants_model(next)
		CharacterCreator.Category.SHOES:
			var next := (character_data.shoe_model_index + 1) % CharacterClothes.shoe_models.size()
			character_data.shoe_model_index = next
			mesh.apply_shoe_model(next)
