extends Node2D

func _draw() -> void:
	draw_circle(Vector2.ZERO, 8.5, Color("d7aa82"))
	draw_arc(Vector2.ZERO, 8.5, PI, TAU, 20, Color("aeb8bf"), 5.0)
	draw_line(Vector2(0, -8), Vector2(7, -1), Color("5a6872"), 2.0)
	draw_circle(Vector2(5.5, -2.4), 1.2, Color("11171c"))
	draw_circle(Vector2(5.5, 2.4), 1.2, Color("11171c"))
