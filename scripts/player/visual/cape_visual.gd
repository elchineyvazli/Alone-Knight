extends Node2D

func _draw() -> void:
	var cape := PackedVector2Array([
		Vector2(4, -10), Vector2(-27, -14), Vector2(-34, 0),
		Vector2(-27, 14), Vector2(4, 10)
	])
	var outline := PackedVector2Array([
		Vector2(4, -10), Vector2(-27, -14), Vector2(-34, 0),
		Vector2(-27, 14), Vector2(4, 10), Vector2(4, -10)
	])
	draw_colored_polygon(cape, Color("8e2430"))
	draw_polyline(outline, Color("3b1117"), 2.0, true)
