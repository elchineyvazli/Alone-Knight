extends Control

signal back_requested

@onready var back_button: Button = $Card/Back
@onready var reset_button: Button = $Card/Reset


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS

	back_button.pressed.connect(
		func() -> void:
			back_requested.emit()
	)

	reset_button.pressed.connect(
		_on_reset_pressed
	)

	MenuButtonStyler.apply([
		back_button,
		reset_button
	])


func _on_reset_pressed() -> void:
	GameSettings.reset_defaults()