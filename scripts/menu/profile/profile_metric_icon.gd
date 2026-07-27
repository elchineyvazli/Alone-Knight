class_name ProfileMetricIcon
extends RefCounted


static func draw(
	canvas: CanvasItem,
	metric: StringName,
	center: Vector2,
	color: Color
) -> void:
	match metric:
		&"kills":
			_draw_kills(canvas, center, color)
		&"runs":
			_draw_runs(canvas, center, color)
		&"best_run":
			_draw_crown(canvas, center, color)
		&"time":
			_draw_clock(canvas, center, color)
		&"captains":
			_draw_captain(canvas, center, color)


static func _draw_kills(c: CanvasItem, p: Vector2, color: Color) -> void:
	c.draw_line(p + Vector2(-7, -8), p + Vector2(7, 8), color, 2.0, true)
	c.draw_line(p + Vector2(7, -8), p + Vector2(-7, 8), color, 2.0, true)
	c.draw_line(p + Vector2(-10, 5), p + Vector2(-4, 11), color, 2.0, true)
	c.draw_line(p + Vector2(10, 5), p + Vector2(4, 11), color, 2.0, true)


static func _draw_runs(c: CanvasItem, p: Vector2, color: Color) -> void:
	c.draw_arc(p, 9.0, -2.3, 2.5, 18, color, 2.0, true)
	var arrow := PackedVector2Array([
		p + Vector2(7, -8), p + Vector2(12, -8), p + Vector2(10, -3)
	])
	c.draw_colored_polygon(arrow, color)


static func _draw_crown(c: CanvasItem, p: Vector2, color: Color) -> void:
	var crown := PackedVector2Array([
		p + Vector2(-10, 7), p + Vector2(-8, -7), p + Vector2(-2, 0),
		p + Vector2(0, -9), p + Vector2(3, 0), p + Vector2(9, -7),
		p + Vector2(10, 7)
	])
	c.draw_polyline(crown, color, 2.0, true)
	c.draw_line(p + Vector2(-10, 7), p + Vector2(10, 7), color, 2.0)


static func _draw_clock(c: CanvasItem, p: Vector2, color: Color) -> void:
	c.draw_arc(p, 10.0, 0.0, TAU, 24, color, 2.0, true)
	c.draw_line(p, p + Vector2(0, -6), color, 2.0, true)
	c.draw_line(p, p + Vector2(5, 2), color, 2.0, true)


static func _draw_captain(c: CanvasItem, p: Vector2, color: Color) -> void:
	var badge := PackedVector2Array([
		p + Vector2(0, -11), p + Vector2(10, -3), p + Vector2(7, 9),
		p + Vector2(0, 12), p + Vector2(-7, 9), p + Vector2(-10, -3),
		p + Vector2(0, -11)
	])
	c.draw_polyline(badge, color, 2.0, true)
	c.draw_circle(p, 3.0, color)
    