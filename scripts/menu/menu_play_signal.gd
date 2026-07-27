class_name MenuPlaySignal
extends Control

var intensity: float = 0.0:
	set(value):
		intensity = value
		queue_redraw()

var sweep: float = -0.25:
	set(value):
		sweep = value
		queue_redraw()


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE


func _draw() -> void:
	if intensity <= 0.001:
		return
	var glow := Color(0.96, 0.57, 0.16, 0.12 * intensity)
	draw_rect(Rect2(-10.0, -7.0, size.x + 20.0, size.y + 14.0), glow, true)
	var x := lerpf(-70.0, size.x + 70.0, sweep)
	var band := PackedVector2Array([
		Vector2(x - 42.0, -5.0),
		Vector2(x - 5.0, -5.0),
		Vector2(x + 38.0, size.y + 5.0),
		Vector2(x + 1.0, size.y + 5.0)
	])
	draw_colored_polygon(
		band, Color(1.0, 0.78, 0.34, 0.34 * intensity)
	)
	draw_line(
		Vector2(0.0, size.y - 2.0),
		Vector2(size.x * clampf(sweep, 0.0, 1.0), size.y - 2.0),
		Color(1.0, 0.68, 0.22, 0.84 * intensity), 2.0, true
	)