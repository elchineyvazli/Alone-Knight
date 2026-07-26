class_name MenuRedKnightCape
extends RefCounted


static func draw(
	canvas: CanvasItem,
	yaw: float,
	phase: float,
	loadout: Dictionary
) -> void:
	var profile: Dictionary = (
		EquipmentAppearance.cape_profile(
			loadout
		)
	)

	var cape_color: Color = (
		profile["color"]
		if bool(profile["visible"])
		else Color("7d2028")
	)

	var outline: Color = (
		profile["outline"]
		if bool(profile["visible"])
		else Color("2c0b0e")
	)

	var wave: float = sin(
		phase * 1.25
	) * 7.0

	var direction: float = (
		-1.0
		if yaw >= 0.0
		else 1.0
	)

	var points := PackedVector2Array([
		Vector2(-31.0 + yaw * 10.0, -25.0),
		Vector2(30.0 + yaw * 8.0, -22.0),
		Vector2(
			77.0 * direction + wave,
			35.0
		),
		Vector2(
			53.0 * direction - wave * 0.3,
			92.0
		),
		Vector2(-8.0, 48.0)
	])

	canvas.draw_colored_polygon(
		points,
		cape_color
	)

	canvas.draw_polyline(
		PackedVector2Array([
			points[0],
			points[1],
			points[2],
			points[3],
			points[4],
			points[0]
		]),
		outline,
		4.0,
		true
	)