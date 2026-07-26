extends Node2D


func _draw() -> void:
	var profile: Dictionary = EquipmentAppearance.shield_profile(
		EquipmentAppearance.current_loadout()
	)
	var shield_scale: Vector2 = profile["scale"]

	draw_set_transform(
		Vector2.ZERO,
		0.0,
		shield_scale
	)

	var shield := PackedVector2Array([
		Vector2(-7.0, -19.0),
		Vector2(11.0, -16.0),
		Vector2(20.0, 0.0),
		Vector2(11.0, 16.0),
		Vector2(-7.0, 19.0),
		Vector2(-14.0, 0.0)
	])
	var outline := PackedVector2Array([
		shield[0], shield[1], shield[2],
		shield[3], shield[4], shield[5], shield[0]
	])

	draw_colored_polygon(shield, profile["fill"])
	draw_polyline(outline, profile["rim"], 4.0, true)
	draw_line(
		Vector2(-7.0, 0.0),
		Vector2(15.0, 0.0),
		profile["rim"],
		4.0,
		true
	)
	draw_circle(Vector2(2.0, 0.0), 5.5, profile["rim"])
	draw_arc(
		Vector2(2.0, 0.0),
		13.0,
		0.0,
		TAU,
		24,
		Color(1.0, 1.0, 1.0, 0.30),
		2.0
	)