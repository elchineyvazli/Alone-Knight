class_name MenuShowcasePedestal
extends Control

var yaw: float = 0.0
var phase: float = 0.0


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE


func _process(delta: float) -> void:
	phase += delta
	queue_redraw()


func set_yaw(value: float) -> void:
	yaw = value
	queue_redraw()


func _draw() -> void:
	var center := Vector2(
		size.x * 0.53,
		size.y * 0.71
	)

	var pulse: float = (
		0.5
		+ sin(phase * 0.9) * 0.5
	)

	draw_set_transform(
		center,
		0.0,
		Vector2(1.75, 0.38)
	)

	draw_circle(
		Vector2.ZERO,
		104.0,
		Color(0.0, 0.0, 0.0, 0.55)
	)

	draw_arc(
		Vector2.ZERO,
		103.0,
		0.0,
		TAU,
		96,
		Color(
			0.88,
			0.57,
			0.19,
			0.22 + pulse * 0.08
		),
		3.0,
		true
	)

	draw_arc(
		Vector2(
			yaw * 10.0,
			0.0
		),
		76.0,
		0.0,
		TAU,
		96,
		Color(
			0.42,
			0.51,
			0.55,
			0.16
		),
		2.0,
		true
	)

	draw_set_transform(
		Vector2.ZERO,
		0.0,
		Vector2.ONE
	)

	for index: int in range(7):
		var x: float = (
			center.x
			- 132.0
			+ index * 44.0
			+ yaw * index * 0.8
		)

		draw_line(
			Vector2(x, center.y + 48.0),
			Vector2(x + 18.0, center.y + 48.0),
			Color(
				0.76,
				0.61,
				0.34,
				0.18
			),
			2.0,
			true
		)