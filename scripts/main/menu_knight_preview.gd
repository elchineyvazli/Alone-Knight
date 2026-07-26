extends Node2D

var phase: float = 0.0


func _process(delta: float) -> void:
	phase += delta

	position.y = sin(phase * 1.4) * 2.5
	rotation = sin(phase * 0.7) * 0.012

	queue_redraw()


func _draw() -> void:
	draw_ellipse_shadow()

	var cape := PackedVector2Array([
		Vector2(-16.0, -20.0),
		Vector2(-42.0, -13.0),
		Vector2(-48.0, 24.0),
		Vector2(-11.0, 31.0)
	])

	draw_colored_polygon(
		cape,
		Color(0.35, 0.055, 0.06, 1.0)
	)

	draw_line(
		Vector2(-8.0, 17.0),
		Vector2(-15.0, 47.0),
		Color(0.16, 0.19, 0.21, 1.0),
		10.0,
		true
	)

	draw_line(
		Vector2(8.0, 17.0),
		Vector2(15.0, 47.0),
		Color(0.22, 0.26, 0.28, 1.0),
		10.0,
		true
	)

	draw_circle(
		Vector2.ZERO,
		29.0,
		Color(0.27, 0.33, 0.36, 1.0)
	)

	draw_circle(
		Vector2(0.0, -33.0),
		20.0,
		Color(0.48, 0.55, 0.57, 1.0)
	)

	draw_rect(
		Rect2(-18.0, -37.0, 36.0, 8.0),
		Color(0.06, 0.075, 0.08, 1.0),
		true
	)

	_draw_sword()
	_draw_shield()


func draw_ellipse_shadow() -> void:
	draw_set_transform(
		Vector2(0.0, 49.0),
		0.0,
		Vector2(1.6, 0.52)
	)

	draw_circle(
		Vector2.ZERO,
		27.0,
		Color(0.0, 0.0, 0.0, 0.42)
	)

	draw_set_transform(
		Vector2.ZERO,
		0.0,
		Vector2.ONE
	)


func _draw_sword() -> void:
	draw_line(
		Vector2(18.0, 4.0),
		Vector2(61.0, -41.0),
		Color(0.76, 0.82, 0.84, 1.0),
		8.0,
		true
	)

	draw_line(
		Vector2(20.0, 5.0),
		Vector2(62.0, -42.0),
		Color(0.95, 0.98, 1.0, 0.68),
		2.0,
		true
	)

	draw_line(
		Vector2(10.0, -2.0),
		Vector2(28.0, 14.0),
		Color(0.66, 0.48, 0.20, 1.0),
		6.0,
		true
	)


func _draw_shield() -> void:
	var shield := PackedVector2Array([
		Vector2(-24.0, -17.0),
		Vector2(-47.0, -10.0),
		Vector2(-45.0, 18.0),
		Vector2(-24.0, 31.0),
		Vector2(-10.0, 11.0)
	])

	draw_colored_polygon(
		shield,
		Color(0.21, 0.27, 0.30, 1.0)
	)

	draw_polyline(
		PackedVector2Array([
			shield[0],
			shield[1],
			shield[2],
			shield[3],
			shield[4],
			shield[0]
		]),
		Color(0.66, 0.54, 0.31, 1.0),
		4.0,
		true
	)