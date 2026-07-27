class_name MenuCinematicOverlay
extends Control

var phase := 0.0


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE


func _process(delta: float) -> void:
	phase += delta
	queue_redraw()


func _draw() -> void:
	var width := size.x
	var height := size.y

	var pulse := (
		0.5
		+ sin(phase * 0.42) * 0.5
	)

	draw_rect(
		Rect2(0.0, 0.0, width, 17.0),
		Color(0.0, 0.0, 0.0, 0.86)
	)

	draw_rect(
		Rect2(
			0.0,
			height - 17.0,
			width,
			17.0
		),
		Color(0.0, 0.0, 0.0, 0.86)
	)

	draw_line(
		Vector2(
			width * 0.31,
			height * 0.13
		),
		Vector2(
			width * 0.31,
			height * 0.87
		),
		Color(
			0.82,
			0.57,
			0.25,
			0.07 + pulse * 0.025
		),
		1.0
	)

	for index: int in range(3):
		var y := (
			height
			* (0.43 + index * 0.035)
		)

		draw_line(
			Vector2(width * 0.405, y),
			Vector2(
				width * 0.885,
				y - 34.0
			),
			Color(
				0.82,
				0.32,
				0.10,
				0.018 + index * 0.008
			),
			1.0
		)