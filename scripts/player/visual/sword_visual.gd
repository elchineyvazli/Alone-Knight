extends Node2D

func _draw() -> void:
	draw_line(
		Vector2(-8.0, 0.0),
		Vector2(10.0, 0.0),
		Color("57391f"),
		8.0,
		true
	)

	draw_line(
		Vector2(4.0, -10.0),
		Vector2(4.0, 10.0),
		Color("c09a55"),
		5.0,
		true
	)

	draw_line(
		Vector2(10.0, 0.0),
		Vector2(61.0, 0.0),
		Color("dce7eb"),
		9.0,
		true
	)

	draw_line(
		Vector2(12.0, -2.5),
		Vector2(57.0, -2.5),
		Color(1.0, 1.0, 1.0, 0.78),
		2.8,
		true
	)

	draw_line(
		Vector2(59.0, -3.5),
		Vector2(66.0, 0.0),
		Color("eef6f8"),
		5.0,
		true
	)

	draw_line(
		Vector2(59.0, 3.5),
		Vector2(66.0, 0.0),
		Color("c9d5da"),
		5.0,
		true
	)