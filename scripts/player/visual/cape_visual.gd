extends Node2D


func _draw() -> void:
	var profile: Dictionary = EquipmentAppearance.cape_profile(
		EquipmentAppearance.current_loadout()
	)

	if not bool(profile["visible"]):
		return

	var length: float = float(profile["length"])
	var cape := PackedVector2Array([
		Vector2(4.0, -10.0),
		Vector2(-27.0, -14.0),
		Vector2(-length, 0.0),
		Vector2(-27.0, 14.0),
		Vector2(4.0, 10.0)
	])
	var outline := PackedVector2Array([
		cape[0], cape[1], cape[2],
		cape[3], cape[4], cape[0]
	])

	draw_colored_polygon(cape, profile["color"])
	draw_polyline(
		outline,
		profile["outline"],
		2.0,
		true
	)