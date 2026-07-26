class_name MenuRedKnightGear
extends RefCounted


static func draw_back(
	canvas: CanvasItem,
	yaw: float,
	loadout: Dictionary
) -> void:
	if yaw >= 0.0:
		MenuRedKnightSword.draw(
			canvas,
			yaw,
			loadout,
			0.72
		)
	else:
		MenuRedKnightShield.draw(
			canvas,
			yaw,
			loadout,
			0.72
		)


static func draw_front(
	canvas: CanvasItem,
	yaw: float,
	loadout: Dictionary,
	reaction: float
) -> void:
	if yaw >= 0.0:
		MenuRedKnightShield.draw(
			canvas,
			yaw,
			loadout,
			1.0
		)
	else:
		MenuRedKnightSword.draw(
			canvas,
			yaw,
			loadout,
			1.0 + reaction * 0.06
		)