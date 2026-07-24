extends Node2D

func _draw() -> void:
	var shield: PackedVector2Array = PackedVector2Array([
		Vector2(-7.0, -19.0),
		Vector2(11.0, -16.0),
		Vector2(20.0, 0.0),
		Vector2(11.0, 16.0),
		Vector2(-7.0, 19.0),
		Vector2(-14.0, 0.0)
	])

	var outline: PackedVector2Array = PackedVector2Array([
		Vector2(-7.0, -19.0),
		Vector2(11.0, -16.0),
		Vector2(20.0, 0.0),
		Vector2(11.0, 16.0),
		Vector2(-7.0, 19.0),
		Vector2(-14.0, 0.0),
		Vector2(-7.0, -19.0)
	])

	draw_colored_polygon(
		shield,
		Color("aeb9c1")
	)

	draw_polyline(
		outline,
		Color("394750"),
		4.0,
		true
	)

	draw_line(
		Vector2(-7.0, 0.0),
		Vector2(15.0, 0.0),
		Color("697983"),
		4.0,
		true
	)

	draw_circle(
		Vector2(2.0, 0.0),
		5.5,
		Color("52626c")
	)

	draw_arc(
		Vector2(2.0, 0.0),
		13.0,
		0.0,
		TAU,
		24,
		Color(1.0, 1.0, 1.0, 0.30),
		2.0
	)