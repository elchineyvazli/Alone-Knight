class_name ProfileRankCard
extends Control


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_STOP
	queue_redraw()


func _draw() -> void:
	var rect := Rect2(Vector2.ZERO, size)
	draw_rect(rect, Color(0.012, 0.018, 0.024, 0.99), true)
	draw_rect(rect, Color(0.91, 0.62, 0.24, 0.72), false, 2.0)
	draw_rect(
		Rect2(7.0, 7.0, size.x - 14.0, size.y - 14.0),
		Color(0.43, 0.50, 0.53, 0.25),
		false,
		1.0
	)
	draw_line(
		Vector2(0.0, 82.0),
		Vector2(size.x, 82.0),
		Color(0.91, 0.62, 0.24, 0.20),
		1.0
	)
