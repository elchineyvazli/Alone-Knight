class_name ProfileInspectionDial
extends Control

var yaw := 0.0


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE


func set_yaw(value: float) -> void:
	yaw = clampf(value, -1.0, 1.0)
	queue_redraw()


func _draw() -> void:
	var center := Vector2(size.x * 0.5, size.y - 5.0)
	var radius := minf(size.x * 0.42, size.y - 8.0)
	draw_arc(
		center, radius, PI, TAU, 36,
		Color(0.48, 0.56, 0.59, 0.42), 2.0, true
	)
	for index: int in range(9):
		var angle := lerpf(PI, TAU, float(index) / 8.0)
		var outer := center + Vector2.from_angle(angle) * radius
		var inner := center + Vector2.from_angle(angle) * (radius - 6.0)
		draw_line(inner, outer, Color(0.77, 0.61, 0.32, 0.56), 1.0)
	var pointer_angle := lerpf(PI, TAU, (yaw + 1.0) * 0.5)
	var pointer := center + Vector2.from_angle(pointer_angle) * (radius - 3.0)
	draw_line(
		center, pointer,
		Color(1.0, 0.48, 0.12, 0.92), 2.0, true
	)
	draw_circle(center, 3.0, Color(0.96, 0.72, 0.31, 1.0))
    