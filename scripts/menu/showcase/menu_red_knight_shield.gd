class_name MenuRedKnightShield
extends RefCounted


static func draw(
	canvas: CanvasItem,
	yaw: float,
	loadout: Dictionary,
	alpha: float
) -> void:
	var profile: Dictionary = (
		EquipmentAppearance.shield_profile(
			loadout
		)
	)

	var fill: Color = profile["fill"]
	var rim: Color = profile["rim"]

	fill.a *= alpha
	rim.a *= alpha

	var side: float = (
		-1.0
		if yaw <= 0.0
		else 1.0
	)

	var center := Vector2(
		45.0 * side + yaw * 9.0,
		8.0
	)

	var perspective := Vector2(
		0.82 + absf(yaw) * 0.12,
		1.18
	)

	var shield_scale: Vector2 = (
		profile["scale"]
	)

	canvas.draw_set_transform(
		center,
		-yaw * 0.10,
		perspective * shield_scale
	)

	canvas.draw_circle(
		Vector2.ZERO,
		31.0,
		fill
	)

	canvas.draw_arc(
		Vector2.ZERO,
		31.0,
		0.0,
		TAU,
		36,
		rim,
		5.0,
		true
	)

	canvas.draw_line(
		Vector2(-19.0, -19.0),
		Vector2(19.0, 19.0),
		rim,
		4.0,
		true
	)

	canvas.draw_line(
		Vector2(-19.0, 19.0),
		Vector2(19.0, -19.0),
		rim,
		4.0,
		true
	)

	canvas.draw_circle(
		Vector2.ZERO,
		8.0,
		rim
	)

	canvas.draw_set_transform(
		Vector2.ZERO,
		0.0,
		Vector2.ONE
	)