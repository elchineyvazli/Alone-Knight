class_name MenuRedKnightRenderer
extends RefCounted


static func draw(
	canvas: CanvasItem,
	yaw: float,
	phase: float,
	reaction: float,
	loadout: Dictionary
) -> void:
	var bob: float = (
		sin(phase * 1.25) * 2.5
		- reaction * 3.0
	)

	var lean: float = (
		yaw * 0.035
		- reaction * 0.045
	)

	canvas.draw_set_transform(
		Vector2(0.0, bob),
		lean,
		Vector2.ONE
	)

	_draw_shadow(canvas, yaw)

	MenuRedKnightBody.draw_back(
		canvas,
		yaw,
		phase,
		loadout
	)

	MenuRedKnightGear.draw_back(
		canvas,
		yaw,
		loadout
	)

	MenuRedKnightBody.draw_core(
		canvas,
		yaw,
		loadout
	)

	MenuRedKnightHead.draw(
		canvas,
		yaw,
		phase,
		reaction
	)

	MenuRedKnightGear.draw_front(
		canvas,
		yaw,
		loadout,
		reaction
	)

	canvas.draw_set_transform(
		Vector2.ZERO,
		0.0,
		Vector2.ONE
	)


static func _draw_shadow(
	canvas: CanvasItem,
	yaw: float
) -> void:
	canvas.draw_set_transform(
		Vector2(
			yaw * 8.0,
			112.0
		),
		0.0,
		Vector2(
			1.85 - absf(yaw) * 0.28,
			0.42
		)
	)

	canvas.draw_circle(
		Vector2.ZERO,
		42.0,
		Color(0.0, 0.0, 0.0, 0.52)
	)

	canvas.draw_set_transform(
		Vector2.ZERO,
		0.0,
		Vector2.ONE
	)