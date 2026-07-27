class_name MenuPlayEntrance
extends RefCounted


static func play(button: Button, signal_art: MenuPlaySignal) -> Tween:
	var target_position := button.position
	button.pivot_offset = button.size * 0.5
	button.position = target_position + Vector2(-62.0, 0.0)
	button.scale = Vector2.ONE * 0.86
	button.modulate.a = 0.0
	signal_art.intensity = 0.0
	signal_art.sweep = -0.25
	var tween := button.create_tween().set_parallel(true)
	tween.tween_property(button, "position", target_position, 0.48).set_delay(
		0.30
	).set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT)
	tween.tween_property(button, "modulate:a", 1.0, 0.18).set_delay(0.30)
	tween.tween_property(button, "scale", Vector2.ONE * 1.045, 0.46).set_delay(
		0.30
	).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tween.tween_property(signal_art, "intensity", 1.0, 0.13).set_delay(0.30)
	tween.tween_property(signal_art, "sweep", 1.18, 0.62).set_delay(
		0.30
	).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	tween.set_parallel(false)
	tween.tween_property(button, "scale", Vector2.ONE, 0.16)
	tween.parallel().tween_property(signal_art, "intensity", 0.0, 0.34)
	return tween