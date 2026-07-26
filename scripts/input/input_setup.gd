extends RefCounted


static func configure() -> void:
	_add_action("move_left", [KEY_A, KEY_LEFT])
	_add_action("move_right", [KEY_D, KEY_RIGHT])
	_add_action("move_up", [KEY_W, KEY_UP])
	_add_action("move_down", [KEY_S, KEY_DOWN])
	_add_action("attack", [KEY_SPACE, KEY_J])
	_add_action("guard", [KEY_SHIFT, KEY_K])
	_add_action("berserk", [KEY_Q, KEY_B])
	_add_action("pause", [KEY_ESCAPE, KEY_P])


static func _add_action(
	action: StringName,
	keys: Array[int]
) -> void:
	if not InputMap.has_action(action):
		InputMap.add_action(action)

	for key_code: int in keys:
		var event := InputEventKey.new()
		event.keycode = key_code

		if not InputMap.action_has_event(
			action,
			event
		):
			InputMap.action_add_event(
				action,
				event
			)