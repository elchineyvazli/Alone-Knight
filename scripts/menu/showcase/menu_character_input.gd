class_name MenuCharacterInput
extends Control

signal drag_started
signal drag_delta(delta_x: float, speed_x: float)
signal drag_ended
signal tapped
signal turn_requested(direction: float)

var pointer := MenuPointerTracker.new()


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_STOP
	mouse_default_cursor_shape = Control.CURSOR_DRAG
	focus_mode = Control.FOCUS_ALL


func _gui_input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		_touch(event)
	elif (
		event is InputEventScreenDrag
		and pointer.matches(event.index)
	):
		_emit_motion(event.relative.x, event.position)
	elif event is InputEventMouseButton:
		_mouse_button(event)
	elif (
		event is InputEventMouseMotion
		and pointer.matches(-2)
	):
		if Input.is_mouse_button_pressed(
			MOUSE_BUTTON_LEFT
		):
			_emit_motion(event.relative.x, event.position)
	elif event is InputEventKey and event.pressed:
		_key(event)


func _touch(event: InputEventScreenTouch) -> void:
	if event.pressed and not pointer.active:
		_begin(event.index, event.position)
	elif (
		not event.pressed
		and pointer.matches(event.index)
	):
		_end()

	accept_event()


func _mouse_button(event: InputEventMouseButton) -> void:
	if event.button_index != MOUSE_BUTTON_LEFT:
		return

	if event.pressed and not pointer.active:
		_begin(-2, event.position)
	else:
		_end()

	accept_event()


func _key(event: InputEventKey) -> void:
	if event.keycode in [KEY_LEFT, KEY_A]:
		turn_requested.emit(-1.0)
	elif event.keycode in [KEY_RIGHT, KEY_D]:
		turn_requested.emit(1.0)
	else:
		return

	accept_event()


func _begin(index: int, position: Vector2) -> void:
	grab_focus()
	pointer.begin(index, position)
	drag_started.emit()


func _emit_motion(
	delta_x: float,
	position: Vector2
) -> void:
	var motion := pointer.motion(delta_x, position)
	drag_delta.emit(motion.x, motion.y)
	accept_event()


func _end() -> void:
	if not pointer.active:
		return

	if pointer.finish():
		tapped.emit()

	drag_ended.emit()
