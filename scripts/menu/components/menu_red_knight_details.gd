class_name MenuRedKnightDetails
extends RefCounted


static func draw_backlight(
	canvas: CanvasItem,
	yaw: float,
	phase: float
) -> void:
	var pulse := (
		0.5
		+ sin(phase * 0.9) * 0.5
	)

	var center := Vector2(
		-yaw * 13.0,
		-20.0
	)

	for index: int in range(4, 0, -1):
		var radius := 43.0 + index * 18.0

		var color := Color(
			0.95,
			0.18,
			0.04,
			0.012 + pulse * 0.006
		)

		canvas.draw_circle(
			center,
			radius,
			color
		)


static func draw_front(
	canvas: CanvasItem,
	yaw: float,
	phase: float,
	reaction: float
) -> void:
	var side := absf(yaw)
	var center_x := yaw * 7.0

	var shine := (
		0.34
		+ sin(phase * 1.7) * 0.05
	)

	canvas.draw_arc(
		Vector2(
			center_x - yaw * 12.0,
			-8.0
		),
		35.0,
		-1.9,
		-0.15,
		24,
		Color(
			0.95,
			0.70,
			0.34,
			shine * (1.0 - side * 0.4)
		),
		2.0,
		true
	)

	canvas.draw_line(
		Vector2(center_x - 32.0, 36.0),
		Vector2(center_x + 30.0, 36.0),
		Color(0.95, 0.45, 0.12, 0.24),
		2.0,
		true
	)

	var spark_alpha := (
		0.18
		+ reaction * 0.34
	)

	canvas.draw_circle(
		Vector2(
			47.0 - yaw * 12.0,
			-70.0 + sin(phase * 2.1) * 3.0
		),
		2.2 + reaction,
		Color(
			1.0,
			0.42,
			0.10,
			spark_alpha
		)
	)
