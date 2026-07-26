class_name MenuReveal
extends RefCounted


static func play(
	navigation: Control,
	stats: Control,
	showcase: Control,
	caption: Control
) -> void:
	var nav_position := navigation.position
	var stats_position := stats.position
	var showcase_position := showcase.position
	var caption_position := caption.position

	navigation.position = (
		nav_position
		+ Vector2(-34.0, 0.0)
	)

	stats.position = (
		stats_position
		+ Vector2(34.0, 0.0)
	)

	showcase.position = (
		showcase_position
		+ Vector2(0.0, 24.0)
	)

	caption.position = (
		caption_position
		+ Vector2(0.0, 12.0)
	)

	navigation.modulate.a = 0.0
	stats.modulate.a = 0.0
	showcase.modulate.a = 0.0
	caption.modulate.a = 0.0

	var tween := navigation.create_tween()
	tween.set_parallel(true)
	tween.set_trans(Tween.TRANS_QUINT)
	tween.set_ease(Tween.EASE_OUT)

	tween.tween_property(
		navigation,
		"position",
		nav_position,
		0.62
	)

	tween.tween_property(
		navigation,
		"modulate:a",
		1.0,
		0.42
	)

	tween.tween_property(
		showcase,
		"position",
		showcase_position,
		0.78
	).set_delay(0.08)

	tween.tween_property(
		showcase,
		"modulate:a",
		1.0,
		0.50
	).set_delay(0.08)

	tween.tween_property(
		stats,
		"position",
		stats_position,
		0.72
	).set_delay(0.16)

	tween.tween_property(
		stats,
		"modulate:a",
		1.0,
		0.46
	).set_delay(0.16)

	tween.tween_property(
		caption,
		"position",
		caption_position,
		0.70
	).set_delay(0.24)

	tween.tween_property(
		caption,
		"modulate:a",
		1.0,
		0.44
	).set_delay(0.24)