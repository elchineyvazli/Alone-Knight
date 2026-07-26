class_name EquipmentKnightDrawer
extends RefCounted
static func draw(
	canvas: CanvasItem,
	loadout: Dictionary
) -> void:
	_draw_shadow(canvas)
	_draw_cape(canvas, loadout)
	_draw_legs(canvas)
	_draw_body(canvas, loadout)
	_draw_head(canvas, loadout)
	_draw_sword(canvas, loadout)
	_draw_shield(canvas, loadout)
static func _draw_shadow(canvas: CanvasItem) -> void:
	canvas.draw_set_transform(
		Vector2(0.0, 49.0),
		0.0,
		Vector2(1.6, 0.52)
	)
	canvas.draw_circle(
		Vector2.ZERO,
		27.0,
		Color(0.0, 0.0, 0.0, 0.42)
	)
	canvas.draw_set_transform(
		Vector2.ZERO,
		0.0,
		Vector2.ONE
	)
static func _draw_cape(
	canvas: CanvasItem,
	loadout: Dictionary
) -> void:
	var profile: Dictionary = EquipmentAppearance.cape_profile(loadout)
	if not bool(profile["visible"]):
		return
	var length: float = float(profile["length"])
	var points := PackedVector2Array([
		Vector2(-16.0, -20.0),
		Vector2(-42.0, -13.0),
		Vector2(-12.0 - length, 24.0),
		Vector2(-11.0, 31.0)
	])
	canvas.draw_colored_polygon(points, profile["color"])
	canvas.draw_polyline(
		PackedVector2Array([
			points[0], points[1], points[2],
			points[3], points[0]
		]),
		profile["outline"],
		3.0,
		true
	)
static func _draw_legs(canvas: CanvasItem) -> void:
	canvas.draw_line(
		Vector2(-8.0, 17.0),
		Vector2(-15.0, 47.0),
		Color("242b2f"),
		10.0,
		true
	)
	canvas.draw_line(
		Vector2(8.0, 17.0),
		Vector2(15.0, 47.0),
		Color("343c40"),
		10.0,
		true
	)
static func _draw_body(
	canvas: CanvasItem,
	loadout: Dictionary
) -> void:
	var profile: Dictionary = EquipmentAppearance.armor_profile(loadout)
	canvas.draw_circle(Vector2.ZERO, 29.0, profile["base"])
	canvas.draw_circle(Vector2(2.0, 0.0), 21.0, profile["plate"])
	canvas.draw_line(
		Vector2(-17.0, -15.0),
		Vector2(17.0, 15.0),
		profile["trim"],
		5.0,
		true
	)
	canvas.draw_line(
		Vector2(-17.0, 15.0),
		Vector2(17.0, -15.0),
		profile["trim"],
		5.0,
		true
	)
static func _draw_head(
	canvas: CanvasItem,
	loadout: Dictionary
) -> void:
	var profile: Dictionary = EquipmentAppearance.helmet_profile(loadout)
	var style: int = int(profile["style"])
	canvas.draw_circle(
		Vector2(0.0, -33.0),
		20.0,
		Color("d7aa82")
	)
	if style == 0:
		canvas.draw_arc(
			Vector2(0.0, -33.0),
			20.0,
			PI,
			TAU,
			24,
			profile["metal"],
			8.0
		)
	else:
		canvas.draw_circle(
			Vector2(0.0, -35.0),
			21.0,
			profile["metal"]
		)
		canvas.draw_rect(
			Rect2(-19.0, -39.0, 38.0, 9.0),
			profile["dark"],
			true
		)
	if style == 2:
		canvas.draw_line(
			Vector2(-2.0, -55.0),
			Vector2(-12.0, -69.0),
			Color("9b2932"),
			8.0,
			true
		)
static func _draw_sword(
	canvas: CanvasItem,
	loadout: Dictionary
) -> void:
	var profile: Dictionary = EquipmentAppearance.weapon_profile(loadout)
	var length: float = float(profile["length"])
	var width: float = float(profile["width"])
	canvas.draw_line(
		Vector2(18.0, 4.0),
		Vector2(18.0 + length, -37.0),
		profile["blade"],
		width,
		true
	)
	canvas.draw_line(
		Vector2(20.0, 2.0),
		Vector2(17.0 + length, -39.0),
		profile["edge"],
		2.0,
		true
	)
	canvas.draw_line(
		Vector2(9.0, -3.0),
		Vector2(29.0, 14.0),
		Color("c09a55"),
		6.0,
		true
	)
static func _draw_shield(
	canvas: CanvasItem,
	loadout: Dictionary
) -> void:
	var profile: Dictionary = EquipmentAppearance.shield_profile(loadout)
	var shield_scale: Vector2 = profile["scale"]
	canvas.draw_set_transform(
		Vector2(-26.0, 5.0),
		0.0,
		shield_scale
	)
	canvas.draw_circle(Vector2.ZERO, 20.0, profile["fill"])
	canvas.draw_arc(
		Vector2.ZERO,
		20.0,
		0.0,
		TAU,
		28,
		profile["rim"],
		4.0
	)
	canvas.draw_circle(Vector2.ZERO, 6.0, profile["rim"])
	canvas.draw_set_transform(
		Vector2.ZERO,
		0.0,
		Vector2.ONE
	)