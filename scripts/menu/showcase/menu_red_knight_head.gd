class_name MenuRedKnightHead
extends RefCounted


static func draw(
	canvas: CanvasItem,
	yaw: float,
	phase: float,
	reaction: float
) -> void:
	var center := Vector2(
		yaw * 10.0,
		-67.0 - reaction * 2.0
	)

	MenuRedKnightHair.draw_back(
		canvas,
		center,
		yaw,
		phase
	)

	var face_scale := Vector2(
		1.0 - absf(yaw) * 0.18,
		1.0
	)

	canvas.draw_set_transform(
		center,
		0.0,
		face_scale
	)

	canvas.draw_circle(
		Vector2.ZERO,
		29.0,
		Color("d8a27e")
	)

	canvas.draw_arc(
		Vector2.ZERO,
		29.0,
		0.0,
		TAU,
		32,
		Color("5a2d20"),
		3.0,
		true
	)

	canvas.draw_set_transform(
		Vector2.ZERO,
		0.0,
		Vector2.ONE
	)

	MenuRedKnightHair.draw_front(
		canvas,
		center,
		yaw
	)

	MenuRedKnightFace.draw(
		canvas,
		center,
		yaw,
		reaction
	)