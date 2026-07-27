class_name MenuCharacterShowcase
extends Control

signal yaw_changed(value: float)

@onready var knight: MenuRedKnight = $Knight
@onready var pedestal: MenuShowcasePedestal = $Pedestal
@onready var aura: MenuCharacterAura = $Aura
@onready var input_surface: MenuCharacterInput = $InputSurface
@onready var drag_hint: Label = $DragHint
@onready var name_caption: Label = $NameCaption
@onready var left_turn: Button = $LeftTurn
@onready var right_turn: Button = $RightTurn

var turn_model := MenuCharacterTurnModel.new()
var character_layout := MenuCharacterLayout.new()
var hint_tween: Tween


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	input_surface.drag_started.connect(_on_drag_started)
	input_surface.drag_delta.connect(_on_drag_delta)
	input_surface.drag_ended.connect(_on_drag_ended)
	input_surface.tapped.connect(_on_tapped)
	input_surface.turn_requested.connect(_on_turn_requested)
	left_turn.pressed.connect(_on_turn_requested.bind(-1.0))
	right_turn.pressed.connect(_on_turn_requested.bind(1.0))
	character_layout.configure(
		self, knight, pedestal, aura, input_surface,
		name_caption, drag_hint, left_turn, right_turn
	)
	_apply_yaw()


func _process(delta: float) -> void:
	if turn_model.tick(delta):
		_apply_yaw()


func apply_layout(profile: Dictionary) -> void:
	character_layout.apply(profile)


func _on_drag_started() -> void:
	turn_model.begin_drag()
	_fade_hint()


func _on_drag_delta(delta_x: float, speed_x: float) -> void:
	turn_model.drag(delta_x, speed_x)
	_apply_yaw()


func _on_drag_ended() -> void:
	turn_model.end_drag()


func _on_turn_requested(direction: float) -> void:
	turn_model.nudge(direction)
	_apply_yaw()
	AudioService.play_ui_focus()
	_fade_hint()


func _on_tapped() -> void:
	knight.react()
	AudioService.play_ui_press()
	_fade_hint()


func _apply_yaw() -> void:
	knight.set_yaw(turn_model.yaw)
	pedestal.set_yaw(turn_model.yaw)
	aura.set_yaw(turn_model.yaw)
	yaw_changed.emit(turn_model.yaw)


func _fade_hint() -> void:
	if drag_hint.modulate.a <= 0.01:
		return
	if hint_tween != null and hint_tween.is_valid():
		hint_tween.kill()
	hint_tween = create_tween()
	hint_tween.tween_property(drag_hint, "modulate:a", 0.0, 0.28)