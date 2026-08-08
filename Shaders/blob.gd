extends RigidBody2D

@export var heat_force := 100.0
@export var wobble_strength := 5.0
@export var wobble_speed := 2.0
@export var blob_radius := 50.0
@export var points := 24

@onready var polygon: Polygon2D = $Polygon2D

var original_points: PackedVector2Array


func _ready():
	heat_force = randf_range(150, 400)
	
	create_blob()


func create_blob():
	var new_points = PackedVector2Array()

	for i in range(points):
		var angle = TAU * i / points
		
		# random variation makes it less perfect
		var radius = blob_radius + randf_range(-10, 10)

		var point = Vector2(
			cos(angle) * radius,
			sin(angle) * radius
		)

		new_points.append(point)

	polygon.polygon = new_points
	original_points = new_points
	

func _physics_process(delta):
	apply_central_force(Vector2(0, -heat_force))

	var time = Time.get_ticks_msec() / 1000.0

	var new_points = PackedVector2Array()

	for i in range(original_points.size()):
		var point = original_points[i]

		var offset = sin(
			time * wobble_speed + i
		) * wobble_strength

		point += point.normalized() * offset

		new_points.append(point)

	polygon.polygon = new_points
