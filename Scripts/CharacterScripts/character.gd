extends Node3D
class_name Character

@onready var mesh: MeshComponent = $MeshComponent
@onready var face: FaceComponent = $FaceComponent
@onready var decals: DecalComponent = $DecalComponent
var character_data: CharacterData
@onready var character_model: Node3D = $AnimatedModular
@onready var load_timer: Timer = $LoadTimer


func _ready() -> void:
	load_timer.start()
	character_model.visible = false

	if character_data:
		await apply_data(character_data)

	# Give the renderer time to update all materials/textures
	await RenderingServer.frame_post_draw
	await RenderingServer.frame_post_draw
	await RenderingServer.frame_post_draw
	await RenderingServer.frame_post_draw
	await RenderingServer.frame_post_draw
	await RenderingServer.frame_post_draw



func apply_data(data: CharacterData) -> void:
	character_data = data

	while not mesh.is_ready:
		await get_tree().process_frame

	mesh.apply_head(data.head_index)
	mesh.apply_skin_color(data.skin_color)
	mesh.get_current_face_mesh()

	while not face.is_ready:
		await get_tree().process_frame

	face.apply_data(data)

	await get_tree().process_frame
	await get_tree().process_frame
	await get_tree().process_frame

	face.apply_face_texture(mesh)
	face.start_blinking()

	mesh.apply_hair(data.hair_index)
	mesh.apply_hair_color(data.hair_color)
	mesh.apply_hat(data.hat_model_index)

	mesh.apply_glasses(data.glasses_index)
	mesh.apply_glasses_color(data.glasses_color)
	mesh.apply_glasses_lens_color(data.glasses_lens_color)
	mesh.apply_glasses_vertical_offset(data.glasses_vertical_offset)

	mesh.apply_shirt_model(data.shirt_model_index)
	mesh.apply_shirt_texture(CharacterClothes.shirts[data.shirt_index])

	mesh.apply_pants_model(data.pants_model_index)
	mesh.apply_pants_texture(CharacterClothes.pants[data.pants_index])

	mesh.apply_shoe_model(data.shoe_model_index)
	mesh.apply_shoe_texture(CharacterClothes.shoes[data.shoe_index])

	decals.set_texture("torso_skin", mesh.current_skin_texture)
	decals.set_color("torso_skin", data.skin_color)

	decals.set_texture("left_arm_skin", mesh.current_skin_texture)
	decals.set_color("left_arm_skin", data.skin_color)

	decals.set_texture("right_arm_skin", mesh.current_skin_texture)
	decals.set_color("right_arm_skin", data.skin_color)

	mesh.apply_decal_skin()

	while not decals.is_ready:
		await get_tree().process_frame
		await get_tree().process_frame

	decals.bake_torso(mesh.get_torso_mesh())
	decals.bake_left_arm(mesh.get_left_arm_mesh())
	decals.bake_right_arm(mesh.get_right_arm_mesh())
	print("FINAL FACE TEX:", mesh.get_current_face_mesh().get_surface_override_material(0))
	print("FINAL FRAME:", Engine.get_process_frames())


func _on_load_timer_timeout() -> void:
	character_model.visible = true
	print("waiting")
