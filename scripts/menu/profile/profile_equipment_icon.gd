class_name ProfileEquipmentIcon
extends RefCounted


static func draw(
	canvas: CanvasItem,
	slot: StringName,
	center: Vector2,
	color: Color
) -> void:
	match slot:
		EquipmentSlot.WEAPON:
			_draw_weapon(canvas, center, color)
		EquipmentSlot.SHIELD:
			_draw_shield(canvas, center, color)
		EquipmentSlot.ARMOR:
			_draw_armor(canvas, center, color)
		EquipmentSlot.HELMET:
			_draw_helmet(canvas, center, color)
		EquipmentSlot.CAPE:
			_draw_cape(canvas, center, color)


static func _draw_weapon(c: CanvasItem, p: Vector2, color: Color) -> void:
	c.draw_line(p + Vector2(-7, 9), p + Vector2(8, -9), color, 3.0, true)
	c.draw_line(p + Vector2(-9, 4), p + Vector2(-2, 10), color, 2.0, true)
	c.draw_circle(p + Vector2(9, -10), 2.0, color)


static func _draw_shield(c: CanvasItem, p: Vector2, color: Color) -> void:
	var points := PackedVector2Array([
		p + Vector2(0, -11), p + Vector2(10, -7), p + Vector2(8, 6),
		p + Vector2(0, 12), p + Vector2(-8, 6), p + Vector2(-10, -7),
		p + Vector2(0, -11)
	])
	c.draw_polyline(points, color, 2.0, true)
	c.draw_line(p + Vector2(0, -8), p + Vector2(0, 8), color, 2.0)


static func _draw_armor(c: CanvasItem, p: Vector2, color: Color) -> void:
	var body := PackedVector2Array([
		p + Vector2(-9, -8), p + Vector2(-3, -12), p + Vector2(3, -12),
		p + Vector2(9, -8), p + Vector2(7, 11), p + Vector2(-7, 11),
		p + Vector2(-9, -8)
	])
	c.draw_polyline(body, color, 2.0, true)
	c.draw_line(p + Vector2(-6, 0), p + Vector2(6, 0), color, 2.0)


static func _draw_helmet(c: CanvasItem, p: Vector2, color: Color) -> void:
	c.draw_arc(p, 10.0, PI, TAU, 20, color, 2.0, true)
	c.draw_line(p + Vector2(-10, 0), p + Vector2(-8, 9), color, 2.0)
	c.draw_line(p + Vector2(10, 0), p + Vector2(8, 9), color, 2.0)
	c.draw_line(p + Vector2(-8, 4), p + Vector2(8, 4), color, 2.0)


static func _draw_cape(c: CanvasItem, p: Vector2, color: Color) -> void:
	var cape := PackedVector2Array([
		p + Vector2(-8, -10), p + Vector2(8, -10), p + Vector2(11, 11),
		p + Vector2(2, 7), p + Vector2(-7, 11), p + Vector2(-8, -10)
	])
	c.draw_polyline(cape, color, 2.0, true)
