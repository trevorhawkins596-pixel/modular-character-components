extends Node

# Each entry is an Array[Texture2D] or Array[PackedScene] for a given part slot.
# Add more textures to any array as you create the art - nothing else needs to change.


# Multiplier applied to hair scale for each head, to compensate for
# heads with larger/smaller chin-to-crown proportions. 1.0 = no adjustment.
var head_hair_scale: Array[float] = [
	1.0,   # head_1
	1.0,   # head_2
	1.0,  # head_3 - big chin, hair sits too low/tight
	1,   # head_4
	1,   # head_5
	1,  # head_6
	1,   # head_7
	1,   # head_8
]

var heads: Array[PackedScene] = [
	preload("res://Scenes/HeadScene/head_round1.tscn"),
	preload("res://Scenes/HeadScene/head_round2.tscn"),
	preload("res://Scenes/HeadScene/head_round3.tscn"),
	preload("res://Scenes/HeadScene/head_point1.tscn"),
	preload("res://Scenes/HeadScene/head_point2.tscn"),
	preload("res://Scenes/HeadScene/head_point3.tscn"),
	preload("res://Scenes/HeadScene/head_big1.tscn"),
	preload("res://Scenes/HeadScene/head_big2.tscn"),
	preload("res://Scenes/HeadScene/head_big3.tscn"),
	preload("res://Scenes/HeadScene/head_chisel1.tscn"),
	preload("res://Scenes/HeadScene/head_chisel2.tscn"),
	preload("res://Scenes/HeadScene/head_chisel3.tscn"),

	
	
]


var hair: Array[PackedScene] = [
	preload("res://Assets/CharacterSystem/Hair/hair_bangs1.glb"),
	preload("res://Assets/CharacterSystem/Hair/hair_bangs2.glb"),
	preload("res://Assets/CharacterSystem/Hair/hair_long_shaggy1.glb"),
	preload("res://Assets/CharacterSystem/Hair/hair_medium_bangs1.glb"),
	preload("res://Assets/CharacterSystem/Hair/hair_medium_bangs2.glb"),
	preload("res://Assets/CharacterSystem/Hair/hair_medium_bangs3.glb"),
	preload("res://Assets/CharacterSystem/Hair/hair_medium_shaggy.glb"),
	preload("res://Assets/CharacterSystem/Hair/hair_short1.glb"),
	preload("res://Assets/CharacterSystem/Hair/hair_short2.glb"),
	preload("res://Assets/CharacterSystem/Hair/hair_short3.glb"),
	preload("res://Assets/CharacterSystem/Hair/norwood1glb.glb"),
	preload("res://Assets/CharacterSystem/Hair/norwood2glb.glb"),
	preload("res://Assets/CharacterSystem/Hair/norwood3glb.glb"),
	preload("res://Assets/CharacterSystem/Hair/norwood4.glb"),

]

var hat_hair: Array[PackedScene] = [
	preload("res://Assets/CharacterSystem/Hat_HatHair/hat_hair_short.glb"),
	preload("res://Assets/CharacterSystem/Hat_HatHair/hat_hair_medium_shaggy.glb"),
	preload("res://Assets/CharacterSystem/Hat_HatHair/hat_hair_medium_bangs.glb"),
	preload("res://Assets/CharacterSystem/Hat_HatHair/hat_hair_long_shaggy.glb"),
	preload("res://Assets/CharacterSystem/Hat_HatHair/hat_hair_long_bangs.glb"),

]

# Hat-hair category indices: 0=Short, 1=MediumShaggy, 2=MediumBangs, 3=LongShaggy, 4=LongBangs
# Maps 1:1 against the `hair` array above by index.
# ⚠️ Entries 0 and 1 (hair_bangs1/hair_bangs2) are GUESSES — the filenames don't specify
# length and there's no "Short Bangs" hat-hair category, so I defaulted them to Short.
# Please verify/adjust these two once you see it in-game.
var hair_category: Array[int] = [
	0,  # 0  hair_bangs1        <- UNCERTAIN, confirm
	0,  # 1  hair_bangs2        <- UNCERTAIN, confirm
	3,  # 2  hair_long_shaggy1
	2,  # 3  hair_medium_bangs1
	2,  # 4  hair_medium_bangs2
	2,  # 5  hair_medium_bangs3
	1,  # 6  hair_medium_shaggy
	0,  # 7  hair_short1
	0,  # 8  hair_short2
	0,  # 9  hair_short3
	0,  # 10 norwood1glb
	0,  # 11 norwood2glb
	0,  # 12 norwood3glb
	0,  # 13 norwood4
]

var hair_pictures: Array [Texture2D] = [
	preload("res://Assets/UI/CreateMenu/HairPictures/Batch1/bald1.png"),
	preload("res://Assets/UI/CreateMenu/HairPictures/Batch1/bald2.png"),
	preload("res://Assets/UI/CreateMenu/HairPictures/Batch1/long1.png"),
	preload("res://Assets/UI/CreateMenu/HairPictures/Batch1/long2.png"),
	preload("res://Assets/UI/CreateMenu/HairPictures/Batch1/long3.png"),
	preload("res://Assets/UI/CreateMenu/HairPictures/Batch1/long4.png"),
	preload("res://Assets/UI/CreateMenu/HairPictures/Batch1/long5.png"),
	preload("res://Assets/UI/CreateMenu/HairPictures/Batch1/long6.png"),
	preload("res://Assets/UI/CreateMenu/HairPictures/Batch1/long7.png"),
	preload("res://Assets/UI/CreateMenu/HairPictures/Batch1/long8.png"),
	preload("res://Assets/UI/CreateMenu/HairPictures/Batch1/medium1.png"),
	preload("res://Assets/UI/CreateMenu/HairPictures/Batch1/medium2.png"),
	preload("res://Assets/UI/CreateMenu/HairPictures/Batch1/medium3.png"),
	preload("res://Assets/UI/CreateMenu/HairPictures/Batch1/medium4.png"),
	preload("res://Assets/UI/CreateMenu/HairPictures/Batch1/medium5.png"),
	preload("res://Assets/UI/CreateMenu/HairPictures/Batch1/medium6.png"),
	preload("res://Assets/UI/CreateMenu/HairPictures/Batch1/short1.png"),
	preload("res://Assets/UI/CreateMenu/HairPictures/Batch1/short2.png"),
	preload("res://Assets/UI/CreateMenu/HairPictures/Batch1/short3.png"),
	preload("res://Assets/UI/CreateMenu/HairPictures/Batch1/short4.png"),
	preload("res://Assets/UI/CreateMenu/HairPictures/Batch1/short5.png"),
	preload("res://Assets/UI/CreateMenu/HairPictures/Batch1/short6.png"),
	preload("res://Assets/UI/CreateMenu/HairPictures/Batch1/short7.png"),
	preload("res://Assets/UI/CreateMenu/HairPictures/Batch1/short8.png"),
	preload("res://Assets/UI/CreateMenu/HairPictures/Batch1/spike1.png"),
	preload("res://Assets/UI/CreateMenu/HairPictures/Batch1/tied1.png"),
	preload("res://Assets/UI/CreateMenu/HairPictures/Batch1/tied2.png"),
	preload("res://Assets/UI/CreateMenu/HairPictures/Batch1/tied3.png"),
	preload("res://Assets/UI/CreateMenu/HairPictures/Batch1/tied4.png"),


]



var beards: Array [Texture2D] = [
	preload("res://Assets/CharacterSystem/FaceParts/Beard/empty.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Beard/beard1.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Beard/beard2.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Beard/beard3.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Beard/beard4.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Beard/beard5.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Beard/beard7.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Beard/beard8.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Beard/beard9.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Beard/beard10.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Beard/beard11.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Beard/beard12.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Beard/beard13.png"),
	
]
var blink_eye: Texture2D = preload("res://Assets/CharacterSystem/FaceParts/Eyes/eyeblink.png")


var eyes: Array[Texture2D] = [
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye1.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye2.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye3.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye4.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye5.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye6.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye7.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye8.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye9.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye10.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye11.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye12.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye13.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye14.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye15.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye16.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye17.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye18.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye19.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye20.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye21.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye22.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye23.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye24.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye25.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye26.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye27.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye28.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye29.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye30.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye31.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye32.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye33.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye34.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye35.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye36.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye37.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye38.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye39.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye40.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye41.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye42.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye43.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye44.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye45.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye46.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye47.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye48.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye49.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye50.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye51.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye53.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye54.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye55.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye56.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye57.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye58.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eyeblink.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Eyes/eye_surprised.png"),
]

var eyebrows: Array[Texture2D] = [
preload("res://Assets/CharacterSystem/FaceParts/eyebrows/brow2.png"),
preload("res://Assets/CharacterSystem/FaceParts/eyebrows/brow3.png"),
preload("res://Assets/CharacterSystem/FaceParts/eyebrows/brow4.png"),
preload("res://Assets/CharacterSystem/FaceParts/eyebrows/brow5.png"),
preload("res://Assets/CharacterSystem/FaceParts/eyebrows/brow7.png"),
preload("res://Assets/CharacterSystem/FaceParts/eyebrows/brow8.png"),
preload("res://Assets/CharacterSystem/FaceParts/eyebrows/brow9.png"),
preload("res://Assets/CharacterSystem/FaceParts/eyebrows/brow10.png"),
preload("res://Assets/CharacterSystem/FaceParts/eyebrows/brow11.png"),
preload("res://Assets/CharacterSystem/FaceParts/eyebrows/brow12.png"),
preload("res://Assets/CharacterSystem/FaceParts/eyebrows/brow13.png"),
preload("res://Assets/CharacterSystem/FaceParts/eyebrows/brow14.png"),
preload("res://Assets/CharacterSystem/FaceParts/eyebrows/brow15.png"),
preload("res://Assets/CharacterSystem/FaceParts/eyebrows/brow16.png"),
preload("res://Assets/CharacterSystem/FaceParts/eyebrows/brow17.png"),
preload("res://Assets/CharacterSystem/FaceParts/eyebrows/brow18.png"),
preload("res://Assets/CharacterSystem/FaceParts/eyebrows/brow19.png"),
preload("res://Assets/CharacterSystem/FaceParts/eyebrows/brow20.png"),
preload("res://Assets/CharacterSystem/FaceParts/eyebrows/brow21.png"),
preload("res://Assets/CharacterSystem/FaceParts/eyebrows/brow22.png"),
preload("res://Assets/CharacterSystem/FaceParts/eyebrows/brow23.png"),
preload("res://Assets/CharacterSystem/FaceParts/eyebrows/brow24.png"),
preload("res://Assets/CharacterSystem/FaceParts/eyebrows/brow.png"),

]

var moustaches: Array[Texture2D] = [
	preload("res://Assets/CharacterSystem/FaceParts/Beard/empty.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Moustache/moustache1.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Moustache/moustache2.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Moustache/moustache3.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Moustache/moustache4.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Moustache/moustache5.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Moustache/moustache6.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Moustache/moustache7.png"),
	preload("res://Assets/CharacterSystem/FaceParts/Moustache/moustache8.png"),

]

var noses: Array[Texture2D] = [
	preload("res://Assets/CharacterSystem/FaceParts/nose/bulb1.png"),
	preload("res://Assets/CharacterSystem/FaceParts/nose/bulb2.png"),
	preload("res://Assets/CharacterSystem/FaceParts/nose/bulb3.png"),
	preload("res://Assets/CharacterSystem/FaceParts/nose/bulb4.png"),
	preload("res://Assets/CharacterSystem/FaceParts/nose/bulb5.png"),
	preload("res://Assets/CharacterSystem/FaceParts/nose/bulb7.png"),
	preload("res://Assets/CharacterSystem/FaceParts/nose/bulb8.png"),
	preload("res://Assets/CharacterSystem/FaceParts/nose/bulb9.png"),
	preload("res://Assets/CharacterSystem/FaceParts/nose/bulb10.png"),
	preload("res://Assets/CharacterSystem/FaceParts/nose/bulb11.png"),
	preload("res://Assets/CharacterSystem/FaceParts/nose/bulb12.png"),
	preload("res://Assets/CharacterSystem/FaceParts/nose/bulb13.png"),
	preload("res://Assets/CharacterSystem/FaceParts/nose/hook1.png"),
	preload("res://Assets/CharacterSystem/FaceParts/nose/hook2.png"),
	preload("res://Assets/CharacterSystem/FaceParts/nose/hook3.png"),
	preload("res://Assets/CharacterSystem/FaceParts/nose/hook4.png"),
	preload("res://Assets/CharacterSystem/FaceParts/nose/hook5.png"),
	preload("res://Assets/CharacterSystem/FaceParts/nose/pig1.png"),
	preload("res://Assets/CharacterSystem/FaceParts/nose/pig2.png"),
	preload("res://Assets/CharacterSystem/FaceParts/nose/nose8.png"),
	preload("res://Assets/CharacterSystem/FaceParts/nose/point1.png"),
	preload("res://Assets/CharacterSystem/FaceParts/nose/point2.png"),
	preload("res://Assets/CharacterSystem/FaceParts/nose/point3.png"),
	preload("res://Assets/CharacterSystem/FaceParts/nose/point4.png"),
	preload("res://Assets/CharacterSystem/FaceParts/nose/point5.png"),
	preload("res://Assets/CharacterSystem/FaceParts/nose/point6.png"),
	preload("res://Assets/CharacterSystem/FaceParts/nose/point7.png"),
	preload("res://Assets/CharacterSystem/FaceParts/nose/nose7.png"),


]

var mouths: Array[Texture2D] = [
	preload("res://Assets/CharacterSystem/FaceParts/mouth/Normal/mouthteeth1.png"),
	preload("res://Assets/CharacterSystem/FaceParts/mouth/Normal/mouthteeth2.png"),
	preload("res://Assets/CharacterSystem/FaceParts/mouth/Normal/mouthteeth3.png"),
	preload("res://Assets/CharacterSystem/FaceParts/mouth/Normal/mouthteeth4.png"),
	preload("res://Assets/CharacterSystem/FaceParts/mouth/Normal/mouthteeth5.png"),
	preload("res://Assets/CharacterSystem/FaceParts/mouth/Normal/mouthteeth6.png"),
	preload("res://Assets/CharacterSystem/FaceParts/mouth/Normal/mouth1.png"),
	preload("res://Assets/CharacterSystem/FaceParts/mouth/Normal/mouth2.png"),
	preload("res://Assets/CharacterSystem/FaceParts/mouth/Normal/mouth3.png"),
	preload("res://Assets/CharacterSystem/FaceParts/mouth/Normal/mouth4.png"),
	preload("res://Assets/CharacterSystem/FaceParts/mouth/Normal/mouth5.png"),
	preload("res://Assets/CharacterSystem/FaceParts/mouth/Normal/mouth6.png"),
	preload("res://Assets/CharacterSystem/FaceParts/mouth/Normal/mouth7.png"),
	preload("res://Assets/CharacterSystem/FaceParts/mouth/Normal/mouth8.png"),
	preload("res://Assets/CharacterSystem/FaceParts/mouth/Normal/mouth10.png"),
	preload("res://Assets/CharacterSystem/FaceParts/mouth/Normal/mouth11.png"),
	preload("res://Assets/CharacterSystem/FaceParts/mouth/Normal/mouth12.png"),
	preload("res://Assets/CharacterSystem/FaceParts/mouth/Normal/mouth13.png"),
	preload("res://Assets/CharacterSystem/FaceParts/mouth/Normal/mouth14.png"),
	preload("res://Assets/CharacterSystem/FaceParts/mouth/Normal/mouth15.png"),
	preload("res://Assets/CharacterSystem/FaceParts/mouth/Normal/mouth16.png"),
	preload("res://Assets/CharacterSystem/FaceParts/mouth/Normal/mouth17.png"),
	preload("res://Assets/CharacterSystem/FaceParts/mouth/Normal/mouth18.png"),
]

var mouths_colored: Array[Texture2D] = [
preload("res://Assets/CharacterSystem/FaceParts/mouth/Colored/mouthcolor1.png"),
preload("res://Assets/CharacterSystem/FaceParts/mouth/Colored/mouthcolor2.png"),
preload("res://Assets/CharacterSystem/FaceParts/mouth/Colored/mouthcolor3.png"),
preload("res://Assets/CharacterSystem/FaceParts/mouth/Colored/mouthcolor4.png"),
preload("res://Assets/CharacterSystem/FaceParts/mouth/Colored/mouthcolor5.png"),
preload("res://Assets/CharacterSystem/FaceParts/mouth/Colored/mouthcolor6.png"),
preload("res://Assets/CharacterSystem/FaceParts/mouth/Colored/mouthcolor7.png"),
preload("res://Assets/CharacterSystem/FaceParts/mouth/Colored/mouthcolor8.png"),
preload("res://Assets/CharacterSystem/FaceParts/mouth/Colored/mouthcolor9.png"),


]
var wrinkles: Array[Texture2D] = [
preload("res://Assets/CharacterSystem/FaceParts/Beard/empty.png"),
preload("res://Assets/CharacterSystem/FaceParts/Wrinkle/wrinkle1.png"),
preload("res://Assets/CharacterSystem/FaceParts/Wrinkle/wrinkle2.png"),
preload("res://Assets/CharacterSystem/FaceParts/Wrinkle/wrinkle3.png"),
preload("res://Assets/CharacterSystem/FaceParts/Wrinkle/wrinkle4.png"),
preload("res://Assets/CharacterSystem/FaceParts/Wrinkle/wrinkle5.png"),
preload("res://Assets/CharacterSystem/FaceParts/Wrinkle/wrinkle6.png"),
preload("res://Assets/CharacterSystem/FaceParts/Wrinkle/wrinkle7.png"),
preload("res://Assets/CharacterSystem/FaceParts/Wrinkle/wrinkle8.png"),
preload("res://Assets/CharacterSystem/FaceParts/Wrinkle/wrinkle10.png"),
preload("res://Assets/CharacterSystem/FaceParts/Wrinkle/wrinkle11.png"),
preload("res://Assets/CharacterSystem/FaceParts/Wrinkle/wrinkle12.png"),
preload("res://Assets/CharacterSystem/FaceParts/Wrinkle/wrinkle13.png"),
preload("res://Assets/CharacterSystem/FaceParts/Wrinkle/wrinkle14.png"),
]


var eye_makeup: Array[Texture2D] = [
preload("res://Assets/CharacterSystem/FaceParts/Beard/empty.png"),
preload("res://Assets/CharacterSystem/FaceParts/MakeupEyes/eye_makeup1.png"),
preload("res://Assets/CharacterSystem/FaceParts/MakeupEyes/eye_makeup2.png"),
preload("res://Assets/CharacterSystem/FaceParts/MakeupEyes/eye_makeup3.png"),
preload("res://Assets/CharacterSystem/FaceParts/MakeupEyes/eye_makeup4.png"),
]

var cheek_makeup: Array[Texture2D] = [
preload("res://Assets/CharacterSystem/FaceParts/Beard/empty.png"),
preload("res://Assets/CharacterSystem/FaceParts/MakeupCheek/cheek_1.png"),
preload("res://Assets/CharacterSystem/FaceParts/MakeupCheek/cheek_2.png"),
preload("res://Assets/CharacterSystem/FaceParts/MakeupCheek/cheek_3.png"),
preload("res://Assets/CharacterSystem/FaceParts/MakeupCheek/cheek4.png"),
]

var face_makeup: Array[Texture2D] = [
preload("res://Assets/CharacterSystem/FaceParts/Beard/empty.png"),
preload("res://Assets/CharacterSystem/FaceParts/MakeupFace/facepaint1.png"),
preload("res://Assets/CharacterSystem/FaceParts/MakeupFace/facepaint2.png"),
preload("res://Assets/CharacterSystem/FaceParts/MakeupFace/facepaint3.png"),
]

var piercings: Array[Texture2D] = [
preload("res://Assets/CharacterSystem/FaceParts/Beard/empty.png"),
preload("res://Assets/CharacterSystem/FaceParts/Piercings/eyebrow2.png"),
preload("res://Assets/CharacterSystem/FaceParts/Piercings/eyebrow3.png"),
preload("res://Assets/CharacterSystem/FaceParts/Piercings/nose1.png"),
preload("res://Assets/CharacterSystem/FaceParts/Piercings/nose2.png"),
preload("res://Assets/CharacterSystem/FaceParts/Piercings/septum2.png"),
preload("res://Assets/CharacterSystem/FaceParts/Piercings/septum.png"),
preload("res://Assets/CharacterSystem/FaceParts/Piercings/all1.png")
]
