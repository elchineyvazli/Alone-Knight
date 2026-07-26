class_name MenuRedKnightSword
extends RefCounted


static func draw(
	canvas: CanvasItem,
	yaw: float,
	loadout: Dictionary,
	alpha: float
) -> void:
	var profile: Dictionary = (
		EquipmentAppearance.weapon_profile(
			loadout
		)
	)

	var blade: Color = profile["blade"]
	var edge: Color = profile["edge"]
	var grip: Color = profile["grip"]

	blade.a *= alpha
	edge.a *= alpha
	grip.a *= alpha

	var side: float = (
		1.0
		if yaw <= 0.0
		else -1.0
	)

	var hand := Vector2(
		34.0 * side + yaw * 7.0,
		10.0
	)

	var tip := Vector2(
		94.0 * side + yaw * 18.0,
		83.0
	)

	canvas.draw_line(
		hand,
		tip,
		blade,
		float(profile["width"]),
		true
	)

	canvas.draw_line(
		hand + Vector2(2.0 * side, -1.0),
		tip + Vector2(2.0 * side, -2.0),
		edge,
		2.0,
		true
	)

	canvas.draw_line(
		hand + Vector2(-11.0, -8.0),
		hand + Vector2(11.0, 8.0),
		Color(0.74, 0.53, 0.22, alpha),
		7.0,
		true
	)

	canvas.draw_line(
		hand - Vector2(8.0 * side, 8.0),
		hand + Vector2(5.0 * side, 5.0),
		grip,
		8.0,
		true
	)