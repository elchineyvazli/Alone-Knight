extends Button

@export var action_name: StringName


func _ready() -> void:
	focus_mode = Control.FOCUS_NONE
	button_down.connect(_press_action)
	button_up.connect(_release_action)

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


func _exit_tree() -> void:
	_release_action()


func _press_action() -> void:
	Input.action_press(action_name)
	GameSettings.vibrate(22, 0.32)


func _release_action() -> void:
	Input.action_release(action_name)


func _apply_settings() -> void:
	self_modulate.a = GameSettings.button_opacity