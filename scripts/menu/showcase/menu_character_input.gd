class_name MenuCharacterInput
extends Control

signal drag_started
signal drag_delta(
	delta_x: float,
	speed_x: float
)
signal drag_ended
signal tapped

const TAP_DISTANCE: float = 18.0
const TAP_TIME_MS: int = 330

var pointer_active: bool = false
var pointer_index: int = -1
var press_position := Vector2.ZERO
var total_distance: float = 0.0
var press_time_ms: int = 0
var last_time_ms: int = 0


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_STOP
	mouse_default_cursor_shape = (
		Control.CURSOR_DRAG
	)


func _gui_input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		_handle_touch(event)
	elif event is InputEventScreenDrag:
		_handle_touch_drag(event)
	elif event is InputEventMouseButton:
		_handle_mouse_button(event)
	elif event is InputEventMouseMotion:
		_handle_mouse_motion(event)


func _handle_touch(
	event: InputEventScreenTouch
) -> void:
	if event.pressed and not pointer_active:
		_begin_pointer(
			event.index,
			event.position
		)
		accept_event()
		return

	if (
		not event.pressed
		and pointer_active
		and event.index == pointer_index
	):
		_end_pointer()
		accept_event()


func _handle_touch_drag(
	event: InputEventScreenDrag
) -> void:
	if (
		not pointer_active
		or event.index != pointer_index
	):
		return

	_apply_motion(
		event.relative.x,
		event.position
	)
	accept_event()


func _handle_mouse_button(
	event: InputEventMouseButton
) -> void:
	if event.button_index != MOUSE_BUTTON_LEFT:
		return

	if event.pressed and not pointer_active:
		_begin_pointer(
			-2,
			event.position
		)
	else:
		_end_pointer()

	accept_event()


func _handle_mouse_motion(
	event: InputEventMouseMotion
) -> void:
	if (
		not pointer_active
		or pointer_index != -2
		or not Input.is_mouse_button_pressed(
			MOUSE_BUTTON_LEFT
		)
	):
		return

	_apply_motion(
		event.relative.x,
		event.position
	)
	accept_event()


func _begin_pointer(
	index: int,
	position_value: Vector2
) -> void:
	pointer_active = true
	pointer_index = index
	press_position = position_value
	total_distance = 0.0
	press_time_ms = Time.get_ticks_msec()
	last_time_ms = press_time_ms
	drag_started.emit()


func _apply_motion(
	delta_x: float,
	position_value: Vector2
) -> void:
	var now: int = Time.get_ticks_msec()
	var elapsed_ms: int = maxi(
		now - last_time_ms,
		1
	)

	total_distance = maxf(
		total_distance,
		press_position.distance_to(
			position_value
		)
	)

	var speed_x: float = (
		delta_x
		/ (float(elapsed_ms) / 1000.0)
	)

	last_time_ms = now
	drag_delta.emit(delta_x, speed_x)


func _end_pointer() -> void:
	if not pointer_active:
		return

	var elapsed: int = (
		Time.get_ticks_msec()
		- press_time_ms
	)

	if (
		total_distance <= TAP_DISTANCE
		and elapsed <= TAP_TIME_MS
	):
		tapped.emit()

	drag_ended.emit()
	pointer_active = false
	pointer_index = -1