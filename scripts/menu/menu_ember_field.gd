extends Control

const COUNT: int = 38

var embers: Array[Dictionary] = []
var phase: float = 0.0
var random := RandomNumberGenerator.new()


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	random.seed = 78291
	resized.connect(_reset)
	call_deferred("_reset")


func _process(delta: float) -> void:
	phase += delta

	for ember: Dictionary in embers:
		var position: Vector2 = ember["position"]
		var speed: float = ember["speed"]

		position.y -= speed * delta
		position.x += sin(
			phase * float(ember["drift"])
			+ float(ember["offset"])
		) * delta * 8.0

		if position.y < -16.0:
			position.y = size.y + 16.0
			position.x = random.randf_range(
				0.0,
				size.x
			)

		ember["position"] = position

	queue_redraw()


func _draw() -> void:
	for ember: Dictionary in embers:
		var position: Vector2 = ember["position"]
		var radius: float = ember["radius"]
		var alpha: float = ember["alpha"]

		draw_circle(
			position,
			radius,
			Color(1.0, 0.34, 0.08, alpha)
		)

		if radius > 1.5:
			draw_line(
				position,
				position + Vector2(0.0, 5.0),
				Color(1.0, 0.52, 0.18, alpha * 0.45),
				1.0
			)


func _reset() -> void:
	if size.x <= 0.0 or size.y <= 0.0:
		return

	embers.clear()

	for index: int in range(COUNT):
		embers.append({
			"position": Vector2(
				random.randf_range(0.0, size.x),
				random.randf_range(0.0, size.y)
			),
			"speed": random.randf_range(9.0, 27.0),
			"radius": random.randf_range(0.8, 2.2),
			"alpha": random.randf_range(0.14, 0.52),
			"drift": random.randf_range(0.3, 1.1),
			"offset": float(index)
		})