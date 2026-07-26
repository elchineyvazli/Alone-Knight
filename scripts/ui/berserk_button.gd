extends Button

@export var action_name: StringName = &"berserk"

var player: Node
var action_held: bool = false
var pulse_time: float = 0.0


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
	_find_player()


func _process(delta: float) -> void:
	if player == null or not is_instance_valid(player):
		_find_player()

	var ready: bool = _berserk_ready()
	disabled = not ready
	pivot_offset = size * 0.5

	if ready:
		pulse_time += delta

		var pulse: float = (
			1.0
			+ sin(pulse_time * 7.0) * 0.045
		)

		scale = Vector2.ONE * pulse
		modulate = Color(1.0, 0.88, 0.55, 1.0)
	else:
		pulse_time = 0.0
		scale = Vector2.ONE
		modulate = Color(0.48, 0.48, 0.52, 0.82)

		if action_held:
			_release_action()


func _press_action() -> void:
	if not _berserk_ready():
		return

	action_held = true
	Input.action_press(action_name)
	GameSettings.vibrate(42, 0.70)


func _release_action() -> void:
	if not action_held:
		return

	action_held = false
	Input.action_release(action_name)


func _berserk_ready() -> bool:
	if player == null:
		return false

	if not player.has_method("berserk_ready"):
		return false

	return bool(
		player.call("berserk_ready")
	)


func _find_player() -> void:
	player = get_tree().get_first_node_in_group(
		"player"
	)


func _apply_settings() -> void:
	self_modulate.a = GameSettings.button_opacity


func _exit_tree() -> void:
	_release_action()