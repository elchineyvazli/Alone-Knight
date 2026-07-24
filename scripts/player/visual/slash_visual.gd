extends Node2D

func _draw() -> void:
	draw_arc(
		Vector2(8.0, 0.0),
		58.0,
		-1.02,
		1.02,
		36,
		Color(0.92, 0.98, 1.0, 0.90),
		10.0,
		true
	)

	draw_arc(
		Vector2(8.0, 0.0),
		70.0,
		-0.84,
		0.84,
		32,
		Color(0.55, 0.80, 1.0, 0.38),
		4.0,
		true
	)