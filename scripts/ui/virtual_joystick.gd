extends Control

const BASE_RADIUS: float = 70.0
const BASE_KNOB_RADIUS: float = 28.0

@export var radius: float = BASE_RADIUS
@export var knob_radius: float = BASE_KNOB_RADIUS

var active_touch: int = -1
var dragging_mouse: bool = false
var knob := Vector2.ZERO


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_STOP

	var refresh := Callable(
		self,
		"_apply_settings"
	)

	if not GameSettings.is_connected(
		"settings_changed",
		refresh
	):
		GameSettings.connect(
			"settings_changed",
			refresh
		)

	_apply_settings()


func _gui_input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		_handle_touch(event)

	elif (
		event is InputEventScreenDrag
		and event.index == active_touch
	):
		_set_knob(event.position)

	elif (
		event is InputEventMouseButton
		and event.button_index == MOUSE_BUTTON_LEFT
	):
		dragging_mouse = event.pressed

		if dragging_mouse:
			_set_knob(event.position)
		else:
			_reset()

	elif event is InputEventMouseMotion and dragging_mouse:
		_set_knob(event.position)


func _handle_touch(
	event: InputEventScreenTouch
) -> void:
	if event.pressed and active_touch == -1:
		active_touch = event.index
		_set_knob(event.position)

	elif not event.pressed and event.index == active_touch:
		active_touch = -1
		_reset()


func _set_knob(local_position: Vector2) -> void:
	var center: Vector2 = size * 0.5

	knob = (
		local_position - center
	).limit_length(radius)

	GameInput.move_vector = (
		knob / maxf(radius, 1.0)
	)

	queue_redraw()


func _reset() -> void:
	knob = Vector2.ZERO
	GameInput.move_vector = Vector2.ZERO
	queue_redraw()


func _apply_settings() -> void:
	radius = BASE_RADIUS * GameSettings.joystick_scale
	knob_radius = BASE_KNOB_RADIUS * GameSettings.joystick_scale
	self_modulate.a = GameSettings.button_opacity
	queue_redraw()


func _draw() -> void:
	var center: Vector2 = size * 0.5

	draw_circle(
		center,
		radius,
		Color(0.08, 0.10, 0.12, 0.55)
	)

	draw_arc(
		center,
		radius,
		0.0,
		TAU,
		64,
		Color(0.72, 0.80, 0.85, 0.35),
		3.0
	)

	draw_circle(
		center + knob,
		knob_radius,
		Color(0.72, 0.82, 0.90, 0.72)
	)