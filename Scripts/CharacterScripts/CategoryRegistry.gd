class_name CategoryRegistry
extends RefCounted

## Builds the category -> behavior table once. Owned by CharacterCreator,
## consumed by CharacterCreator + CharacterCreatorUI. No editing logic lives
## here — only "what options exist" and "which component/key does this
## category touch."

static func build(mesh: MeshComponent, face: FaceComponent, decals: DecalComponent,
 character_data: CharacterData, mouth_options: Array) -> Dictionary:
	var Category = CharacterCreator.Category

	return {
		Category.HEAD: {
			"options": CharacterParts.heads,
			"apply": func(i):
				character_data.head_index = i
				mesh.apply_head(i)
				face.apply_face_texture(mesh),
			"transform_keys": [],
			"color_target": mesh, "color_part_key": "skin", "palette_key": "skin", "data_field": "skin_color",
		},
		Category.HAIR: {
			"options": CharacterParts.hair_pictures,
			"apply": func(i): character_data.hair_index = i; mesh.apply_hair(i),
			"transform_keys": [],
			"color_target": mesh, "color_part_key": "hair", "palette_key": "hair", "data_field": "hair_color",
		},
		Category.EYES: {
			"options": CharacterParts.eyes,
			"apply": func(i):
				character_data.eye_index = i
				face.set_eye_texture(CharacterParts.eyes[i]),
			"transform_target": face, "transform_keys": ["left_eye", "right_eye"],
			"allowed_ops": ["position", "scale", "rotation"],
		},
		Category.EYEBROWS: {
			"options": CharacterParts.eyebrows,
			"apply": func(i):
				character_data.eyebrow_index = i
				face.set_texture("left_eyebrow", CharacterParts.eyebrows[i])
				face.set_texture("right_eyebrow", CharacterParts.eyebrows[i])
				face.set_color("left_eyebrow", character_data.eyebrow_color)
				face.set_color("right_eyebrow", character_data.eyebrow_color),
			"transform_target": face, "transform_keys": ["left_eyebrow", "right_eyebrow"],
			"allowed_ops": ["position", "scale", "rotation"],
			"color_target": face, "color_part_key": "eyebrow", "palette_key": "eyebrow", "data_field": "eyebrow_color",
		},
		Category.NOSE: {
			"options": CharacterParts.noses,
			"apply": func(i): character_data.nose_index = i; face.set_texture("nose", CharacterParts.noses[i]),
			"transform_target": face, "transform_keys": ["nose"],
			"allowed_ops": ["position_y", "scale"],
		},
		Category.MOUTH: {
			"options": mouth_options,
			"apply": func(i):
				var entry: Dictionary = mouth_options[i]
				character_data.mouth_index = i
				character_data.mouth_is_colored = entry["is_colored"]
				face.set_mouth(entry["texture"], entry["is_colored"], character_data.mouth_color),
			"transform_target": face, "transform_keys": ["mouth"],
			"allowed_ops": ["position_y", "scale"],
			"color_target": face, "color_part_key": "mouth", "palette_key": "mouth", "data_field": "mouth_color",
			"refresh_grid_on_color": true,
		},
		Category.FACIAL_HAIR: {
			"options": [], "apply": func(_i): pass, "transform_keys": [],
			"sub_categories": [Category.BEARD, Category.MOUSTACHE, Category.WRINKLE, Category.GLASSES],
		},
		Category.BEARD: {
			"options": CharacterParts.beards,
			"apply": func(i):
				character_data.beard_index = i
				face.set_texture("beard", CharacterParts.beards[i])
				face.set_color("beard", character_data.beard_color),
			"transform_keys": [],
			"color_target": face, "color_part_key": "beard", "palette_key": "beard", "data_field": "beard_color",
		},
		Category.MOUSTACHE: {
			"options": CharacterParts.moustaches,
			"apply": func(i):
				character_data.moustache_index = i
				face.set_texture("moustache", CharacterParts.moustaches[i])
				face.set_color("moustache", character_data.moustache_color),
			"transform_target": face, "transform_keys": ["moustache"],
			"allowed_ops": ["position_y", "scale"],
			"color_target": face, "color_part_key": "moustache", "palette_key": "moustache", "data_field": "moustache_color",
		},
		Category.WRINKLE: {
			"options": CharacterParts.wrinkles,
			"apply": func(i):
				character_data.wrinkle_index = i
				face.set_texture("wrinkle", CharacterParts.wrinkles[i])
				face.set_color("wrinkle", character_data.wrinkle_color),
			"transform_target": face, "transform_keys": ["wrinkle"],
			"allowed_ops": ["position_y", "scale"],
			"color_target": face, "color_part_key": "wrinkle", "palette_key": "", "data_field": "wrinkle_color",
		},
		Category.GLASSES: {
			"options": CharacterClothes.glasses_pictures,
			"apply": func(i):
				character_data.glasses_index = i
				mesh.apply_glasses(i)
				mesh.apply_glasses_color(character_data.glasses_color)
				mesh.apply_glasses_lens_color(character_data.glasses_lens_color),
			"transform_target": mesh, "transform_keys": ["glasses"],
			"allowed_ops": ["position_y"],
			"color_target": mesh, "color_part_key": "glasses", "palette_key": "glasses", "palette_label": "Rim Color", "data_field": "glasses_color",
			"palette_key_2": "glasses_lens", "palette_label_2": "Lens Color",
			"color_part_key_2": "glasses_lens", "data_field_2": "glasses_lens_color",
		},

		Category.MAKEUP: {
			"options": [], "apply": func(_i): pass, "transform_keys": [],
			"sub_categories": [Category.EYE_MAKEUP, Category.CHEEK_MAKEUP, Category.FACE_MAKEUP, Category.PIERCINGS],
		},
		Category.EYE_MAKEUP: {
			"options": CharacterParts.eye_makeup,
			"apply": func(i):
				character_data.eye_makeup_index = i
				face.set_texture("eye_makeup", CharacterParts.eye_makeup[i])
				face.set_color("eye_makeup", character_data.eye_makeup_color),
			"transform_target": face, "transform_keys": ["eye_makeup"],
			"allowed_ops": ["position_y", "scale"],
			"tint_thumbnails": true, "tint_source": "eye_makeup_color",
			"color_target": face, "color_part_key": "eye_makeup", "palette_key": "makeup", "data_field": "eye_makeup_color",
			"refresh_grid_on_color": true,
		},
		Category.CHEEK_MAKEUP: {
			"options": CharacterParts.cheek_makeup,
			"apply": func(i):
				character_data.cheek_makeup_index = i
				face.set_texture("cheek_makeup", CharacterParts.cheek_makeup[i])
				face.set_color("cheek_makeup", character_data.cheek_makeup_color),
			"transform_target": face, "transform_keys": ["cheek_makeup"],
			"allowed_ops": ["position_y", "scale"],
			"tint_thumbnails": true, "tint_source": "cheek_makeup_color",
			"color_target": face, "color_part_key": "cheek_makeup", "palette_key": "makeup", "data_field": "cheek_makeup_color",
			"refresh_grid_on_color": true,
		},
		Category.FACE_MAKEUP: {
			"options": CharacterParts.face_makeup,
			"apply": func(i):
				character_data.face_makeup_index = i
				face.set_texture("face_makeup", CharacterParts.face_makeup[i])
				face.set_color("face_makeup", character_data.face_makeup_color),
			"transform_keys": [],
			"tint_thumbnails": true, "tint_source": "face_makeup_color",
			"color_target": face, "color_part_key": "face_makeup", "palette_key": "makeup", "data_field": "face_makeup_color",
			"refresh_grid_on_color": true,
		},
		Category.PIERCINGS: {
			"options": CharacterParts.piercings,
			"apply": func(i):
				character_data.piercings_index = i
				face.set_texture("piercings", CharacterParts.piercings[i])
				face.set_color("piercings", character_data.piercings_color),
			"transform_target": face, "transform_keys": ["piercings"],
			"allowed_ops": ["position_y", "scale"],
			"tint_thumbnails": true, "tint_source": "piercings_color",
			"color_target": face, "color_part_key": "piercings", "palette_key": "piercings", "data_field": "piercings_color",
			"refresh_grid_on_color": true,
		},

		Category.CLOTHING: {
			"options": [], "apply": func(_i): pass, "transform_keys": [],
			"sub_categories": [Category.SHIRT, Category.FRONT_LOGO, Category.BACK_LOGO, Category.PANTS, Category.SHOES, Category.HAT],
		},
		Category.SHIRT: {
			"options": CharacterClothes.shirts,
			"apply": func(i):
				character_data.shirt_index = i
				mesh.apply_shirt_texture(CharacterClothes.shirts[i]),
			"transform_keys": [], "allowed_ops": ["style_cycle"],
		},
		Category.FRONT_LOGO: {
			"options": CharacterClothes.logos,
			"apply": func(i):
				character_data.front_logo_index = i
				decals.set_texture("front_logo", CharacterClothes.logos[i]),
			"transform_target": decals, "transform_keys": ["front_logo"],
			"allowed_ops": ["position_y", "scale"],
		},
		Category.BACK_LOGO: {
			"options": CharacterClothes.logos,
			"apply": func(i):
				character_data.back_logo_index = i
				decals.set_texture("back_logo", CharacterClothes.logos[i]),
			"transform_target": decals, "transform_keys": ["back_logo"],
			"allowed_ops": ["position_y", "scale"],
		},
		Category.PANTS: {
			"options": CharacterClothes.pants,
			"apply": func(i): character_data.pants_index = i; mesh.apply_pants_texture(CharacterClothes.pants[i]),
			"transform_keys": [], "allowed_ops": ["style_cycle"],
		},
		Category.SHOES: {
			"options": CharacterClothes.shoes,
			"apply": func(i): character_data.shoe_index = i; mesh.apply_shoe_texture(CharacterClothes.shoes[i]),
			"transform_keys": [], "allowed_ops": ["style_cycle"],
		},
		Category.HAT: {
			"options": CharacterClothes.hats,
			"apply": func(i): character_data.hat_model_index = i; mesh.apply_hat(i),
			"transform_keys": [],
		},
		Category.TATTOO: {
			"options": [], "apply": func(_i): pass, "transform_keys": [],
			"sub_categories": [Category.FRONT_TATTOO, Category.BACK_TATTOO, Category.LEFT_TATTOO, Category.RIGHT_TATTOO],
		},
		Category.FRONT_TATTOO: {
			"options": CharacterClothes.tattoos,
			"apply": func(i):
				character_data.front_tattoo_index = i
				decals.set_texture("front_torso_tattoo", CharacterClothes.tattoos[i]),
			"transform_target": decals, "transform_keys": ["front_torso_tattoo"],
			"allowed_ops": ["position_y", "scale"],
		},
		Category.BACK_TATTOO: {
			"options": CharacterClothes.tattoos,
			"apply": func(i):
				character_data.back_tattoo_index = i
				decals.set_texture("back_torso_tattoo", CharacterClothes.tattoos[i]),
			"transform_target": decals, "transform_keys": ["back_torso_tattoo"],
			"allowed_ops": ["position_y", "scale"],
		},
		Category.LEFT_TATTOO: {
			"options": CharacterClothes.tattoos,
			"apply": func(i):
				character_data.left_tattoo_index = i
				decals.set_texture("left_arm_tattoo", CharacterClothes.tattoos[i]),
			"transform_target": decals, "transform_keys": ["left_arm_tattoo"],
			"allowed_ops": ["position_y", "scale"],
		},
		Category.RIGHT_TATTOO: {
			"options": CharacterClothes.tattoos,
			"apply": func(i):
				character_data.right_tattoo_index = i
				decals.set_texture("right_arm_tattoo", CharacterClothes.tattoos[i]),
			"transform_target": decals, "transform_keys": ["right_arm_tattoo"],
			"allowed_ops": ["position_y", "scale"],
		},
	}
