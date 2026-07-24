extends Node2D

func _draw() -> void:
	draw_circle(Vector2.ZERO, 14.0, Color("536675"))
	draw_circle(Vector2(2, 0), 10.5, Color("8395a2"))
	draw_line(Vector2(-8, -8), Vector2(8, 8), Color("2c3942"), 3.0)
	draw_line(Vector2(-8, 8), Vector2(8, -8), Color("2c3942"), 3.0)
