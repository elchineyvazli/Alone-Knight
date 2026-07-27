class_name UiButtonMotion
extends RefCounted

const TWEEN_META: StringName = &"ui_motion_tween"


static func attach(
	button: Button,
	primary: bool = false
) -> void:
	button.pivot_offset = button.size * 0.5

	button.resized.connect(
		func() -> void:
			button.pivot_offset = button.size * 0.5
	)

	button.mouse_entered.connect(
		func() -> void:
			_hover(button, primary)
	)

	button.mouse_exited.connect(
		func() -> void:
			_leave(button)
	)

	button.focus_entered.connect(
		func() -> void:
			_hover(button, primary)
	)

	button.focus_exited.connect(
		func() -> void:
			_leave(button)
	)

	button.pressed.connect(
		func() -> void:
			_press(button)
	)


static func _hover(
	button: Button,
	primary: bool
) -> void:
	AudioService.play_ui_focus()

	var target_scale := Vector2.ONE * (
		1.018
		if primary
		else 1.012
	)

	_animate(
		button,
		target_scale,
		0.12
	)


static func _leave(button: Button) -> void:
	_animate(
		button,
		Vector2.ONE,
		0.15
	)


static func _press(button: Button) -> void:
	AudioService.play_ui_press()
	_kill_existing_tween(button)

	var tween := button.create_tween()

	button.set_meta(
		TWEEN_META,
		tween
	)

	tween.set_trans(Tween.TRANS_QUAD)
	tween.set_ease(Tween.EASE_OUT)

	tween.tween_property(
		button,
		"scale",
		Vector2.ONE * 0.97,
		0.06
	)

	tween.tween_property(
		button,
		"scale",
		Vector2.ONE,
		0.12
	)


static func _animate(
	button: Button,
	target: Vector2,
	duration: float
) -> void:
	_kill_existing_tween(button)

	var tween := button.create_tween()

	button.set_meta(
		TWEEN_META,
		tween
	)

	tween.set_trans(Tween.TRANS_QUAD)
	tween.set_ease(Tween.EASE_OUT)

	tween.tween_property(
		button,
		"scale",
		target,
		duration
	)


static func _kill_existing_tween(
	button: Button
) -> void:
	if not button.has_meta(TWEEN_META):
		return

	var existing: Variant = button.get_meta(
		TWEEN_META
	)

	if (
		existing is Tween
		and existing.is_valid()
	):
		existing.kill()

	button.remove_meta(TWEEN_META)
