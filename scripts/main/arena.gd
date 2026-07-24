extends Node2D

const ARENA_SIZE := Vector2(2600.0, 1800.0)
const GRID_STEP := 80

func _ready() -> void:
	queue_redraw()

func _draw() -> void:
	var area: Rect2 = Rect2(-ARENA_SIZE * 0.5, ARENA_SIZE)
	draw_rect(area, Color("202a2f"))

	for x in range(int(area.position.x), int(area.end.x) + 1, GRID_STEP):
		draw_line(Vector2(x, area.position.y), Vector2(x, area.end.y), Color(1, 1, 1, 0.035), 1.0)

	for y in range(int(area.position.y), int(area.end.y) + 1, GRID_STEP):
		draw_line(Vector2(area.position.x, y), Vector2(area.end.x, y), Color(1, 1, 1, 0.035), 1.0)

	draw_circle(Vector2.ZERO, 170.0, Color(0.18, 0.34, 0.27, 0.36))
	draw_arc(Vector2.ZERO, 170.0, 0.0, TAU, 96, Color(0.55, 0.82, 0.64, 0.65), 4.0)
	draw_arc(Vector2.ZERO, 820.0, 0.0, TAU, 128, Color(0.65, 0.55, 0.38, 0.28), 5.0)
