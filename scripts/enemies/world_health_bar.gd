extends Node2D

var ratio: float = 1.0


func _ready() -> void:
	var refresh := Callable(
		self,
		"_refresh_visibility"
	)

	if not GameSettings.is_connected(
		"settings_changed",
		refresh
	):
		GameSettings.connect(
			"settings_changed",
			refresh
		)

	_refresh_visibility()


func set_ratio(value: float) -> void:
	ratio = clampf(value, 0.0, 1.0)
	queue_redraw()


func _refresh_visibility() -> void:
	visible = (
		GameSettings.enemy_health_bars_enabled
	)


func _draw() -> void:
	var background := Rect2(
		-25.0,
		-3.0,
		50.0,
		6.0
	)

	var fill := Rect2(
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