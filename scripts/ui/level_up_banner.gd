class_name LevelUpBanner
extends Label

var animation: Tween


func _ready() -> void:
	visible = false
	modulate.a = 0.0


func show_level(new_level: int) -> void:
	text = "LEVEL UP\nLEVEL %d" % new_level
	visible = true

	pivot_offset = size * 0.5
	scale = Vector2(0.72, 0.72)
	modulate = Color(
		1.0,
		0.86,
		0.42,
		0.0
	)

	if animation != null and animation.is_valid():
		animation.kill()

	animation = create_tween()

	animation.tween_property(
		self,
		"modulate:a",
		1.0,
		0.10
	)

	animation.parallel().tween_property(
		self,
		"scale",
		Vector2.ONE * 1.08,
		0.18
	)

	animation.tween_property(
		self,
		"scale",
		Vector2.ONE,
		0.10
	)

	animation.tween_interval(1.15)

	animation.tween_property(
		self,
		"modulate:a",
		0.0,
		0.30
	)

	animation.tween_callback(
		Callable(self, "_hide_banner")
	)


func _hide_banner() -> void:
	visible = false