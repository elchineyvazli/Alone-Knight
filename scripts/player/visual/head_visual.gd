extends Node2D


func _draw() -> void:
	var profile: Dictionary = EquipmentAppearance.helmet_profile(
		EquipmentAppearance.current_loadout()
	)
	var style: int = int(profile["style"])

	draw_circle(Vector2.ZERO, 8.5, Color("d7aa82"))

	if style == 0:
		draw_arc(
			Vector2.ZERO,
			8.5,
			PI,
			TAU,
			20,
			profile["metal"],
			5.0
		)
	else:
		draw_arc(
			Vector2.ZERO,
			9.5,
			PI,
			TAU,
			20,
			profile["metal"],
			7.0
		)
		draw_line(
			Vector2(0.0, -8.0),
			Vector2(7.0, -1.0),
			profile["dark"],
			2.0
		)

	if style == 2:
		draw_line(
			Vector2(-2.0, -9.0),
			Vector2(-7.0, -16.0),
			Color("9b2932"),
			4.0,
			true
		)

	draw_circle(Vector2(5.5, -2.4), 1.2, Color("11171c"))
	draw_circle(Vector2(5.5, 2.4), 1.2, Color("11171c"))