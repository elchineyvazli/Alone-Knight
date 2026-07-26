class_name MenuRedKnightBody
extends RefCounted


static func draw_back(
	canvas: CanvasItem,
	yaw: float,
	phase: float,
	loadout: Dictionary
) -> void:
	MenuRedKnightCape.draw(
		canvas,
		yaw,
		phase,
		loadout
	)

	MenuRedKnightArmor.draw_legs(
		canvas,
		yaw
	)


static func draw_core(
	canvas: CanvasItem,
	yaw: float,
	loadout: Dictionary
) -> void:
	MenuRedKnightArmor.draw_core(
		canvas,
		yaw,
		loadout
	)