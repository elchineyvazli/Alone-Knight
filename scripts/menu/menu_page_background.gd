class_name MenuPageBackground
extends Control

const EMBER_COUNT: int = 24

var phase: float = 0.0
var embers: Array[Dictionary] = []
var random := RandomNumberGenerator.new()


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE

	random.seed = 48291

	resized.connect(
		_rebuild_embers
	)

	call_deferred(
		"_rebuild_embers"
	)


func _process(delta: float) -> void:
	phase += delta

	for ember: Dictionary in embers:
		var point: Vector2 = ember["point"]
		var speed: float = ember["speed"]
		var drift: float = ember["drift"]

		point.y -= speed * delta

		point.x += sin(
			phase * drift
			+ float(ember["offset"])
		) * delta * 4.0

		if point.y < -12.0:
			point.y = size.y + 12.0
			point.x = random.randf_range(
				0.0,
				size.x
			)

		ember["point"] = point

	queue_redraw()


func _draw() -> void:
	draw_rect(
		Rect2(
			Vector2.ZERO,
			size
		),
		Color(
			0.012,
			0.018,
			0.024,
			1.0
		)
	)

	var center := Vector2(
		size.x * 0.52,
		size.y * 0.54
	)

	draw_circle(
		center,
		minf(size.x, size.y) * 0.52,
		Color(
			0.065,
			0.080,
			0.090,
			0.50
		)
	)

	draw_circle(
		center,
		minf(size.x, size.y) * 0.31,
		Color(
			0.18,
			0.105,
			0.040,
			0.11
		)
	)

	var horizon_y: float = size.y * 0.77

	draw_line(
		Vector2(
			0.0,
			horizon_y
		),
		Vector2(
			size.x,
			horizon_y
		),
		Color(
			0.63,
			0.54,
			0.34,
			0.09
		),
		2.0
	)

	for ember: Dictionary in embers:
		var point: Vector2 = ember["point"]
		var radius: float = ember["radius"]
		var alpha: float = ember["alpha"]

		draw_circle(
			point,
			radius,
			Color(
				1.0,
				0.37,
				0.10,
				alpha
			)
		)


func _rebuild_embers() -> void:
	if size.x <= 0.0 or size.y <= 0.0:
		return

	embers.clear()

	for index: int in range(EMBER_COUNT):
		embers.append({
			"point": Vector2(
				random.randf_range(
					0.0,
					size.x
				),
				random.randf_range(
					0.0,
					size.y
				)
			),
			"speed": random.randf_range(
				7.0,
				18.0
			),
			"drift": random.randf_range(
				0.35,
				0.90
			),
			"radius": random.randf_range(
				0.7,
				1.7
			),
			"alpha": random.randf_range(
				0.12,
				0.35
			),
			"offset": index
		})