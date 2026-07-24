extends Node2D

var ratio: float = 1.0

func set_ratio(value: float) -> void:
	ratio = clampf(value, 0.0, 1.0)
	queue_redraw()

func _draw() -> void:
	var background: Rect2 = Rect2(
		-25.0,
		-3.0,
		50.0,
		6.0
	)
	var fill: Rect2 = Rect2(
		-24.0,
		-2.0,
		48.0 * ratio,
		4.0
	)

	draw_rect(
		background,
		Color(0.05, 0.06, 0.07, 0.90),
		true
	)
	draw_rect(
		fill,
		Color(0.72, 0.18, 0.16, 1.0),
		true
	)