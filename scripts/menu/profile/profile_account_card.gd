class_name ProfileAccountCard
extends Control

var linked := false


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE


func set_linked(value: bool) -> void:
	linked = value
	queue_redraw()


func _draw() -> void:
	var rect := Rect2(Vector2.ZERO, size)
	draw_rect(rect, Color(0.018, 0.026, 0.032, 0.94), true)
	draw_rect(rect, Color(0.28, 0.34, 0.37, 0.55), false, 1.0)
	var accent := (
		Color(0.26, 0.75, 0.48, 0.92)
		if linked
		else Color(0.82, 0.52, 0.18, 0.72)
	)
	draw_line(Vector2.ZERO, Vector2(size.x, 0.0), accent, 2.0)
	draw_circle(Vector2(72.0, 74.0), 3.0, accent)
