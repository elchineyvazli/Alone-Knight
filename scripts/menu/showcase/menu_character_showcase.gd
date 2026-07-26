class_name MenuCharacterShowcase
extends Control

signal yaw_changed(value: float)

@onready var knight: MenuRedKnight = $Knight
@onready var pedestal: MenuShowcasePedestal = $Pedestal
@onready var input_surface: MenuCharacterInput = $InputSurface
@onready var drag_hint: Label = $DragHint

var turn_model := MenuCharacterTurnModel.new()
var hint_tween: Tween


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE

	input_surface.drag_started.connect(
		_on_drag_started
	)
	input_surface.drag_delta.connect(
		_on_drag_delta
	)
	input_surface.drag_ended.connect(
		_on_drag_ended
	)
	input_surface.tapped.connect(
		_on_tapped
	)

	_apply_yaw()


func _process(delta: float) -> void:
	if turn_model.tick(delta):
		_apply_yaw()


func _on_drag_started() -> void:
	turn_model.begin_drag()
	_fade_hint()


func _on_drag_delta(
	delta_x: float,
	speed_x: float
) -> void:
	turn_model.drag(delta_x, speed_x)
	_apply_yaw()


func _on_drag_ended() -> void:
	turn_model.end_drag()


func _on_tapped() -> void:
	knight.react()
	AudioService.play_ui_press()
	_fade_hint()


func _apply_yaw() -> void:
	knight.set_yaw(turn_model.yaw)
	pedestal.set_yaw(turn_model.yaw)
	yaw_changed.emit(turn_model.yaw)


func _fade_hint() -> void:
	if drag_hint.modulate.a <= 0.01:
		return

	if (
		hint_tween != null
		and hint_tween.is_valid()
	):
		hint_tween.kill()

	hint_tween = create_tween()
	hint_tween.tween_property(
		drag_hint,
		"modulate:a",
		0.0,
		0.28
	)