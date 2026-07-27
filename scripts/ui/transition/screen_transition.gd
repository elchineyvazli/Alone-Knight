extends CanvasLayer

var overlay: ColorRect
var active_tween: Tween
var busy: bool = false


func _ready() -> void:
	layer = 1000

	overlay = ColorRect.new()
	overlay.name = "FadeOverlay"
	overlay.color = Color.BLACK
	overlay.mouse_filter = Control.MOUSE_FILTER_STOP
	overlay.set_anchors_and_offsets_preset(
		Control.PRESET_FULL_RECT
	)
	add_child(overlay)

	call_deferred("_fade_from_black")


func fade_to_scene(
	scene_path: String,
	duration: float = 0.38
) -> void:
	if busy:
		return

	if not ResourceLoader.exists(scene_path):
		push_error(
			"Scene does not exist: %s" % scene_path
		)
		return

	busy = true
	_kill_active_tween()
	overlay.mouse_filter = Control.MOUSE_FILTER_STOP

	active_tween = create_tween()
	active_tween.set_trans(Tween.TRANS_SINE)
	active_tween.set_ease(Tween.EASE_IN_OUT)
	active_tween.tween_property(
		overlay,
		"modulate:a",
		1.0,
		duration
	)

	await active_tween.finished

	var error: Error = get_tree().change_scene_to_file(
		scene_path
	)

	if error != OK:
		push_error(
			"Scene transition failed: %s" % error
		)
		busy = false
		return

	await get_tree().process_frame

	active_tween = create_tween()
	active_tween.set_trans(Tween.TRANS_SINE)
	active_tween.set_ease(Tween.EASE_OUT)
	active_tween.tween_property(
		overlay,
		"modulate:a",
		0.0,
		duration
	)

	await active_tween.finished

	overlay.mouse_filter = Control.MOUSE_FILTER_IGNORE
	busy = false


func _fade_from_black() -> void:
	_kill_active_tween()
	overlay.modulate.a = 1.0

	active_tween = create_tween()
	active_tween.set_trans(Tween.TRANS_SINE)
	active_tween.set_ease(Tween.EASE_OUT)
	active_tween.tween_property(
		overlay,
		"modulate:a",
		0.0,
		0.24
	)

	await active_tween.finished
	overlay.mouse_filter = Control.MOUSE_FILTER_IGNORE


func _kill_active_tween() -> void:
	if active_tween != null and active_tween.is_valid():
		active_tween.kill()
