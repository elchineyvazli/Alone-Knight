class_name MenuRedKnightRenderer
extends RefCounted


static func draw(
	canvas: CanvasItem,
	yaw: float,
	phase: float,
	reaction: float,
	loadout: Dictionary
) -> void:
	var bob := (
		sin(phase * 1.25) * 2.5
		- reaction * 3.0
	)

	var lean := (
		yaw * 0.035
		- reaction * 0.045
	)

	var depth_scale := Vector2(
		1.0 - absf(yaw) * 0.08,
		1.0
	)

	canvas.draw_set_transform(
		Vector2(0.0, bob),
		lean,
		depth_scale
	)

	MenuRedKnightDetails.draw_backlight(
		canvas,
		yaw,
		phase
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

	MenuRedKnightDetails.draw_front(
		canvas,
		yaw,
		phase,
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
		Vector2(yaw * 8.0, 112.0),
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

	canvas.draw_arc(
		Vector2.ZERO,
		40.0,
		0.0,
		TAU,
		40,
		Color(0.84, 0.27, 0.08, 0.12),
		2.0,
		true
	)

	canvas.draw_set_transform(
		Vector2.ZERO,
		0.0,
		Vector2.ONE
	)