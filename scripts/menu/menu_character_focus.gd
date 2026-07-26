extends Button

@export var background_path: NodePath


func _ready() -> void:
	flat = true
	focus_mode = Control.FOCUS_NONE
	mouse_default_cursor_shape = (
		Control.CURSOR_POINTING_HAND
	)

	pressed.connect(_on_pressed)


func _on_pressed() -> void:
	var background: Node = get_node_or_null(
		background_path
	)

	if background != null:
		background.call("pulse_character")

	AudioService.play_ui_press()