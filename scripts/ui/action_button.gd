extends Button

@export var action_name: StringName

func _ready() -> void:
	focus_mode = Control.FOCUS_NONE
	button_down.connect(_press_action)
	button_up.connect(_release_action)

func _exit_tree() -> void:
	_release_action()

func _press_action() -> void:
	Input.action_press(action_name)

func _release_action() -> void:
	Input.action_release(action_name)
