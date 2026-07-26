class_name MenuRedKnightHair
extends RefCounted


static func draw_back(
	canvas: CanvasItem,
	center: Vector2,
	yaw: float,
	phase: float
) -> void:
	var wind: float = sin(
		phase * 1.35
	) * 4.0

	var points := PackedVector2Array([
		center + Vector2(-28.0, -11.0),
		center + Vector2(-22.0, -37.0),
		center + Vector2(7.0, -45.0),
		center + Vector2(32.0, -29.0),
		center + Vector2(
			48.0 + wind - yaw * 10.0,
			2.0
		),
		center + Vector2(
			34.0 + wind * 0.4,
			34.0
		),
		center + Vector2(-18.0, 27.0)
	])

	canvas.draw_colored_polygon(
		points,
		Color("b83f1f")
	)

	canvas.draw_polyline(
		PackedVector2Array([
			points[0],
			points[1],
			points[2],
			points[3],
			points[4],
			points[5],
			points[6],
			points[0]
		]),
		Color("651b12"),
		4.0,
		true
	)

	for index: int in range(5):
		var start := center + Vector2(
			-18.0 + index * 10.0,
			-35.0 + absf(2.0 - index) * 3.0
		)

		var end := center + Vector2(
			8.0 + index * 9.0 + wind,
			10.0 + index * 5.0
		)

		canvas.draw_line(
			start,
			end,
			Color("e0672d"),
			4.0,
			true
		)


static func draw_front(
	canvas: CanvasItem,
	center: Vector2,
	yaw: float
) -> void:
	var fringe := PackedVector2Array([
		center + Vector2(-25.0, -17.0),
		center + Vector2(-15.0, -37.0),
		center + Vector2(-2.0, -17.0),
		center + Vector2(8.0, -39.0),
		center + Vector2(17.0, -14.0),
		center + Vector2(29.0, -28.0),
		center + Vector2(25.0, -5.0),
		center + Vector2(yaw * 7.0, -12.0)
	])

	canvas.draw_colored_polygon(
		fringe,
		Color("c44722")
	)