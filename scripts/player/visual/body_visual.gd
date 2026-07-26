extends Node2D


func _draw() -> void:
	var profile: Dictionary = EquipmentAppearance.armor_profile(
		EquipmentAppearance.current_loadout()
	)

	draw_circle(Vector2.ZERO, 14.0, profile["base"])
	draw_circle(Vector2(2.0, 0.0), 10.5, profile["plate"])
	draw_line(
		Vector2(-8.0, -8.0),
		Vector2(8.0, 8.0),
		profile["trim"],
		3.0
	)
	draw_line(
		Vector2(-8.0, 8.0),
		Vector2(8.0, -8.0),
		profile["trim"],
		3.0
	)