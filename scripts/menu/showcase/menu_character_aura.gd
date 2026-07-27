class_name MenuCharacterAura
extends Control

var yaw := 0.0
var phase := 0.0
var focus_x := -1.0
var display_scale := 1.0


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE


func _process(delta: float) -> void:
	phase += delta
	queue_redraw()


func set_yaw(value: float) -> void:
	yaw = value
	queue_redraw()


func set_focus_x(value: float) -> void:
	focus_x = value
	queue_redraw()


func set_display_scale(value: float) -> void:
	display_scale = value
	queue_redraw()


func _draw() -> void:
	var center_x := focus_x if focus_x >= 0.0 else size.x * 0.555
	var center := Vector2(center_x, size.y * 0.48)
	var breath := 0.5 + sin(phase * 0.82) * 0.5
	var shift := Vector2(-yaw * 24.0, sin(phase * 0.33) * 3.0) * display_scale
	for ring: int in range(5, 0, -1):
		var radius := (54.0 + ring * 24.0 + breath * 4.0) * display_scale
		var alpha := 0.008 + ring * 0.006
		draw_circle(center + shift, radius, Color(0.93, 0.31, 0.08, alpha))
	var blade := PackedVector2Array([
		center + Vector2(-72.0 - yaw * 22.0, -170.0) * display_scale,
		center + Vector2(30.0 - yaw * 8.0, -194.0) * display_scale,
		center + Vector2(94.0 + yaw * 12.0, 102.0) * display_scale,
		center + Vector2(-112.0 + yaw * 9.0, 118.0) * display_scale
	])
	draw_colored_polygon(blade, Color(0.71, 0.12, 0.035, 0.035))