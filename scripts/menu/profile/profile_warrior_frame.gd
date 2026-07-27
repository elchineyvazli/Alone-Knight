class_name ProfileWarriorFrame
extends Control

var phase := 0.0


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE


func _process(delta: float) -> void:
	phase += delta
	queue_redraw()


func _draw() -> void:
	var rect := Rect2(Vector2.ZERO, size)
	draw_rect(rect, Color(0.012, 0.018, 0.023, 0.82), true)
	draw_rect(rect, Color(0.45, 0.52, 0.55, 0.42), false, 1.0)
	draw_rect(
		Rect2(6.0, 6.0, size.x - 12.0, size.y - 12.0),
		Color(0.91, 0.59, 0.20, 0.26),
		false,
		2.0
	)
	var center := Vector2(size.x * 0.5, size.y * 0.55)
	for ring: int in range(3):
		draw_arc(
			center,
			86.0 + ring * 44.0,
			0.0,
			TAU,
			72,
			Color(0.88, 0.29, 0.08, 0.08 - ring * 0.018),
			1.0,
			true
		)
	for index: int in range(14):
		var y := 82.0 + index * 27.0
		draw_line(
			Vector2(18.0, y),
			Vector2(size.x - 18.0, y),
			Color(0.55, 0.61, 0.63, 0.025),
			1.0
		)
	var scan := 74.0 + fmod(
		phase * 34.0,
		maxf(size.y - 110.0, 1.0)
	)
	draw_line(
		Vector2(12.0, scan),
		Vector2(size.x - 12.0, scan),
		Color(1.0, 0.48, 0.12, 0.10),
		2.0,
		true
	)
	for index: int in range(8):
		var tick_y := 112.0 + index * 42.0
		draw_line(
			Vector2(8.0, tick_y),
			Vector2(20.0, tick_y),
			Color(0.93, 0.68, 0.29, 0.38),
			2.0,
			true
		)
