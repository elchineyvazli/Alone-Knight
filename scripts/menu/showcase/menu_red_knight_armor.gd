class_name MenuRedKnightArmor
extends RefCounted


static func draw_core(
	canvas: CanvasItem,
	yaw: float,
	loadout: Dictionary
) -> void:
	var armor: Dictionary = (
		EquipmentAppearance.armor_profile(
			loadout
		)
	)

	var side: float = absf(yaw)
	var width: float = lerpf(
		54.0,
		39.0,
		side
	)
	var center_x: float = yaw * 7.0

	var torso := PackedVector2Array([
		Vector2(center_x - width, -28.0),
		Vector2(center_x + width, -28.0),
		Vector2(center_x + width * 0.78, 45.0),
		Vector2(center_x - width * 0.78, 45.0)
	])

	canvas.draw_colored_polygon(
		torso,
		armor["base"]
	)

	canvas.draw_polyline(
		PackedVector2Array([
			torso[0],
			torso[1],
			torso[2],
			torso[3],
			torso[0]
		]),
		armor["trim"],
		4.0,
		true
	)

	canvas.draw_circle(
		Vector2(center_x, -8.0),
		width * 0.67,
		armor["plate"]
	)

	canvas.draw_line(
		Vector2(center_x - width * 0.55, -20.0),
		Vector2(center_x + width * 0.45, 34.0),
		armor["trim"],
		6.0,
		true
	)

	_draw_shoulders(
		canvas,
		center_x,
		width,
		yaw,
		armor
	)

	_draw_belt(
		canvas,
		center_x,
		width
	)


static func draw_legs(
	canvas: CanvasItem,
	yaw: float
) -> void:
	var spread: float = lerpf(
		25.0,
		16.0,
		absf(yaw)
	)

	for direction: float in [-1.0, 1.0]:
		var x: float = (
			yaw * 6.0
			+ spread * direction
		)

		canvas.draw_line(
			Vector2(x, 36.0),
			Vector2(
				x + direction * 5.0,
				102.0
			),
			Color("2a3034"),
			19.0,
			true
		)

		canvas.draw_line(
			Vector2(
				x + direction * 5.0,
				99.0
			),
			Vector2(
				x + direction * 15.0,
				105.0
			),
			Color("171b1e"),
			15.0,
			true
		)


static func _draw_shoulders(
	canvas: CanvasItem,
	center_x: float,
	width: float,
	yaw: float,
	armor: Dictionary
) -> void:
	var left_color: Color = armor["plate"]
	var right_color: Color = armor["plate"]

	if yaw > 0.0:
		left_color.a = 0.72
	elif yaw < 0.0:
		right_color.a = 0.72

	canvas.draw_circle(
		Vector2(
			center_x - width * 0.92,
			-18.0
		),
		20.0,
		left_color
	)

	canvas.draw_circle(
		Vector2(
			center_x + width * 0.92,
			-18.0
		),
		20.0,
		right_color
	)


static func _draw_belt(
	canvas: CanvasItem,
	center_x: float,
	width: float
) -> void:
	canvas.draw_line(
		Vector2(
			center_x - width * 0.72,
			31.0
		),
		Vector2(
			center_x + width * 0.72,
			31.0
		),
		Color("24180f"),
		10.0,
		true
	)

	canvas.draw_rect(
		Rect2(
			center_x - 8.0,
			24.0,
			16.0,
			14.0
		),
		Color("b78735"),
		true
	)