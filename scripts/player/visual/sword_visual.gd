extends Node2D


func _draw() -> void:
	var profile: Dictionary = EquipmentAppearance.weapon_profile(
		EquipmentAppearance.current_loadout()
	)
	var length: float = float(profile["length"])
	var width: float = float(profile["width"])

	draw_line(
		Vector2(-8.0, 0.0),
		Vector2(10.0, 0.0),
		profile["grip"],
		8.0,
		true
	)
	draw_line(
		Vector2(4.0, -10.0),
		Vector2(4.0, 10.0),
		Color("c09a55"),
		5.0,
		true
	)
	draw_line(
		Vector2(10.0, 0.0),
		Vector2(10.0 + length, 0.0),
		profile["blade"],
		width,
		true
	)
	draw_line(
		Vector2(12.0, -2.5),
		Vector2(7.0 + length, -2.5),
		profile["edge"],
		2.8,
		true
	)
	draw_line(
		Vector2(7.0 + length, -3.5),
		Vector2(15.0 + length, 0.0),
		profile["edge"],
		5.0,
		true
	)
	draw_line(
		Vector2(7.0 + length, 3.5),
		Vector2(15.0 + length, 0.0),
		profile["blade"],
		5.0,
		true
	)