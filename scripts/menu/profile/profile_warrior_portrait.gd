class_name ProfileWarriorPortrait
extends Control

signal yaw_changed(value: float)
signal reacted

@onready var knight: MenuRedKnight = $Knight
@onready var input_surface: MenuCharacterInput = $Controls/InputSurface
@onready var inspection_dial: ProfileInspectionDial = $Controls/InspectionDial
@onready var angle_label: Label = $Controls/Angle
@onready var footer: Label = $Controls/Footer
@onready var left_turn: Button = $Controls/LeftTurn
@onready var front_turn: Button = $Controls/FrontTurn
@onready var right_turn: Button = $Controls/RightTurn

var turn_model := MenuCharacterTurnModel.new()


func _ready() -> void:
	turn_model.yaw = -0.12
	input_surface.drag_started.connect(_on_drag_started)
	input_surface.drag_delta.connect(_on_drag_delta)
	input_surface.drag_ended.connect(_on_drag_ended)
	input_surface.tapped.connect(_on_tapped)
	input_surface.turn_requested.connect(_on_turn_requested)
	left_turn.pressed.connect(_on_turn_requested.bind(-1.0))
	right_turn.pressed.connect(_on_turn_requested.bind(1.0))
	front_turn.pressed.connect(_on_front_requested)
	MenuButtonStyler.apply([left_turn, front_turn, right_turn], -1)
	_apply_yaw()


func _process(delta: float) -> void:
	if turn_model.tick(delta):
		_apply_yaw()


func _on_drag_started() -> void:
	turn_model.begin_drag()
	footer.text = "INSPECTION ACTIVE  •  RELEASE FOR INERTIA"


func _on_drag_delta(delta_x: float, speed_x: float) -> void:
	turn_model.drag(delta_x, speed_x)
	_apply_yaw()


func _on_drag_ended() -> void:
	turn_model.end_drag()
	footer.text = "DRAG TO INSPECT  •  TAP FOR RESPONSE"


func _on_tapped() -> void:
	knight.react()
	AudioService.play_ui_press()
	footer.text = "SUBJECT RESPONSE RECORDED"
	reacted.emit()


func _on_turn_requested(direction: float) -> void:
	turn_model.nudge(direction)
	_apply_yaw()
	AudioService.play_ui_focus()


func _on_front_requested() -> void:
	turn_model.reset_front()
	AudioService.play_ui_focus()
	footer.text = "FRONTAL INSPECTION LOCKED"


func _apply_yaw() -> void:
	knight.set_yaw(turn_model.yaw)
	inspection_dial.set_yaw(turn_model.yaw)
	var degrees := roundi(turn_model.yaw * 82.0)
	var sign_prefix := "+" if degrees >= 0 else ""
	angle_label.text = "SCAN %s%d°" % [sign_prefix, degrees]
	yaw_changed.emit(turn_model.yaw)
