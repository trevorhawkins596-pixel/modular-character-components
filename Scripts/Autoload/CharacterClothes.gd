extends Node

var glasses: Array[PackedScene] = [
preload("res://Assets/CharacterSystem/FaceParts/empty.glb"),
preload("res://Assets/CharacterSystem/FaceParts/Glasses/glasses_1.glb"),
preload("res://Assets/CharacterSystem/FaceParts/Glasses/glasses_2.glb"),
preload("res://Assets/CharacterSystem/FaceParts/Glasses/glasses_3.glb"),
preload("res://Assets/CharacterSystem/FaceParts/Glasses/glasses_4.glb"),
]


var glasses_pictures: Array[Texture2D] = [
	preload("res://Assets/UI/CreateMenu/GlassesPictures/empty.png"),
	preload("res://Assets/UI/CreateMenu/GlassesPictures/glasses_1.png"),
	preload("res://Assets/UI/CreateMenu/GlassesPictures/glasses_2.png"),
	preload("res://Assets/UI/CreateMenu/GlassesPictures/glasses_3.png"),
	preload("res://Assets/UI/CreateMenu/GlassesPictures/glasses_4.png"),
]

const SHIRT_HIDDEN_MESHES := {
	0: ["torso", "l_upper_arm", "r_upper_arm"],
	1: ["torso", "l_upper_arm", "r_upper_arm", "l_lower_arm", "r_lower_arm"],
	2: ["torso"],
	3: ["torso", "l_upper_arm", "r_upper_arm", "l_lower_arm", "r_lower_arm"],
}
const PANTS_HIDDEN_MESHES := {
	0: ["thighs", "knee", "shins"],
	1: ["thighs", "knee"],
	2: ["thighs"],
	3: ["thighs", "knee"],
	4: [],
}
const TIGHT_PANTS_BODY_PARTS := {
	0: ["thighs", "knee", "shins"],
	1: ["thighs", "knee"],
	2: ["thighs"],
}
const SHOES_HIDDEN_MESHES := {
	0: [],
	1: ["feet"],
	2: ["feet"],
}

var shirt_models: Array[PackedScene] = [

	preload("res://Scenes/CreateACharacter/ModularCharacterParts/ClothingParts/short_sleeve.tscn"),
	preload("res://Scenes/CreateACharacter/ModularCharacterParts/ClothingParts/long_sleeve.tscn"),
	preload("res://Scenes/CreateACharacter/ModularCharacterParts/ClothingParts/tank_top.tscn"),
	preload("res://Scenes/CreateACharacter/ModularCharacterParts/ClothingParts/hoodie.tscn"),

]

var pants_models: Array[PackedScene] = [
	preload("res://Scenes/CreateACharacter/ModularCharacterParts/ClothingParts/long_pants.tscn"),
	preload("res://Scenes/CreateACharacter/ModularCharacterParts/ClothingParts/long_shorts.tscn"),
	preload("res://Scenes/CreateACharacter/ModularCharacterParts/ClothingParts/short_shorts.tscn"),
	preload("res://Scenes/CreateACharacter/ModularCharacterParts/ClothingParts/skirt.tscn"),
	preload("res://Scenes/CreateACharacter/ModularCharacterParts/ClothingParts/short_skirt.tscn")
]

var shoe_models: Array[PackedScene] = [
	preload("res://Scenes/CreateACharacter/ModularCharacterParts/ClothingParts/shoes.tscn"),
	preload("res://Scenes/CreateACharacter/ModularCharacterParts/ClothingParts/boots.tscn"),

	
]

var shirts: Array[Texture2D] = [
	preload("res://Assets/CharacterSystem/Clothes/Shirts/shirtbase.png"),
	preload("res://Assets/CharacterSystem/Clothes/Shirts/hoodietest.png"),
]

var pants: Array[Texture2D] = [
	preload("res://Assets/CharacterSystem/Clothes/Pants/pants1.png"),
	preload("res://Assets/CharacterSystem/Clothes/Pants/pants2.png"),
	preload("res://Assets/CharacterSystem/Clothes/Pants/pants3.png"),
	
]

var shoes: Array[Texture2D] = [
	preload("res://Assets/CharacterSystem/Clothes/Shoes/shoes.png"),
	preload("res://Assets/CharacterSystem/Clothes/Shoes/boots.png"),
]


var hats: Array[PackedScene] = [
	preload("res://Assets/CharacterSystem/FaceParts/empty.glb"),   # index 0 = no hat equipped
	preload("res://Assets/CharacterSystem/Hat_HatHair/ballcap.glb"),
	preload("res://Assets/CharacterSystem/Hat_HatHair/beanie.glb"),
]

var tattoos: Array[Texture2D] = [
	preload("res://Assets/CharacterSystem/Tattoos/anchor.png"),
]

var logos: Array[Texture2D] = [
	preload("res://Assets/CharacterSystem/Tattoos/anchor.png"),
]
