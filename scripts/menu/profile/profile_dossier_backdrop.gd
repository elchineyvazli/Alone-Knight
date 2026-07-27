class_name ProfileDossierBackdrop
extends Control

var phase := 0.0


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE


func _process(delta: float) -> void:
	phase += delta
	queue_redraw()


func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, size), Color(0.006, 0.009, 0.013, 0.48))
	var spacing := 44.0
	var grid_color := Color(0.43, 0.50, 0.53, 0.035)
	var x := fmod(phase * 3.0, spacing)
	while x < size.x:
		draw_line(Vector2(x, 0.0), Vector2(x, size.y), grid_color, 1.0)
		x += spacing
	var y := 0.0
	while y < size.y:
		draw_line(Vector2(0.0, y), Vector2(size.x, y), grid_color, 1.0)
		y += spacing
	var center := Vector2(size.x * 0.53, size.y * 0.55)
	for ring: int in range(4, 0, -1):
		draw_circle(
			center,
			90.0 + ring * 54.0,
			Color(0.65, 0.13, 0.045, 0.008 + ring * 0.004)
		)
	var scan_y := fmod(phase * 22.0, maxf(size.y, 1.0))
	draw_line(
		Vector2(0.0, scan_y),
		Vector2(size.x, scan_y),
		Color(0.96, 0.58, 0.18, 0.045),
		2.0,
		true
	)
	_draw_corner(Vector2(20.0, 20.0), Vector2.ONE)
	_draw_corner(Vector2(size.x - 20.0, 20.0), Vector2(-1.0, 1.0))
	_draw_corner(Vector2(20.0, size.y - 20.0), Vector2(1.0, -1.0))
	_draw_corner(Vector2(size.x - 20.0, size.y - 20.0), -Vector2.ONE)


func _draw_corner(origin: Vector2, direction: Vector2) -> void:
	var color := Color(0.92, 0.66, 0.27, 0.28)
	draw_line(origin, origin + Vector2(48.0 * direction.x, 0.0), color, 2.0)
	draw_line(origin, origin + Vector2(0.0, 48.0 * direction.y), color, 2.0)
