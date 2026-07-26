class_name MenuRedKnightFace
extends RefCounted


static func draw(
	canvas: CanvasItem,
	center: Vector2,
	yaw: float,
	reaction: float
) -> void:
	var eye_y: float = center.y - 3.0
	var eye_gap: float = lerpf(
		10.0,
		5.5,
		absf(yaw)
	)

	var face_shift: float = yaw * 7.0
	var left_eye := Vector2(
		center.x + face_shift - eye_gap,
		eye_y
	)
	var right_eye := Vector2(
		center.x + face_shift + eye_gap,
		eye_y
	)

	canvas.draw_line(
		left_eye + Vector2(-6.0, -5.0),
		left_eye + Vector2(5.0, -2.0),
		Color("3a211b"),
		3.0,
		true
	)

	canvas.draw_line(
		right_eye + Vector2(-5.0, -2.0),
		right_eye + Vector2(6.0, -5.0),
		Color("3a211b"),
		3.0,
		true
	)

	canvas.draw_circle(
		left_eye,
		2.7,
		Color("72b8c7")
	)

	canvas.draw_circle(
		right_eye,
		2.7,
		Color("72b8c7")
	)

	canvas.draw_line(
		Vector2(
			center.x + face_shift,
			center.y + 1.0
		),
		Vector2(
			center.x + face_shift + yaw * 4.0,
			center.y + 10.0
		),
		Color("8c5844"),
		2.0,
		true
	)

	canvas.draw_line(
		Vector2(
			center.x + face_shift - 8.0,
			center.y + 17.0
		),
		Vector2(
			center.x + face_shift + 8.0,
			center.y + 15.0 - reaction * 2.0
		),
		Color("4f271f"),
		2.5,
		true
	)

	canvas.draw_arc(
		Vector2(
			center.x + face_shift,
			center.y + 20.0
		),
		11.0,
		0.22,
		PI - 0.22,
		18,
		Color("69372c"),
		2.0,
		true
	)