extends Control

const MAIN_MENU_SCENE := "res://scenes/main_menu.tscn"

@onready var back_button: Button = $Header/Back
@onready var reset_button: Button = $Header/Reset
@onready var notice_label: Label = $Header/Notice


func _ready() -> void:
	back_button.pressed.connect(
		_on_back_pressed
	)

	reset_button.pressed.connect(
		_on_reset_pressed
	)

	MenuButtonStyler.apply([
		back_button,
		reset_button
	])

	back_button.grab_focus()


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file(
		MAIN_MENU_SCENE
	)


func _on_reset_pressed() -> void:
	GameSettings.reset_defaults()

	notice_label.text = (
		"DEFAULT SETTINGS RESTORED"
	)