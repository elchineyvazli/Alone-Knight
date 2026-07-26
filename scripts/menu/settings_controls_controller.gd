extends Control

@onready var joystick: HSlider = $Card/Joystick
@onready var opacity: HSlider = $Card/ButtonOpacity
@onready var joystick_value: Label = $Card/JoystickValue
@onready var opacity_value: Label = $Card/OpacityValue
@onready var left_handed: CheckButton = $Card/LeftHanded
@onready var vibration: CheckButton = $Card/Vibration

var syncing: bool = false


func _ready() -> void:
	joystick.value_changed.connect(
		_on_joystick_changed
	)

	opacity.value_changed.connect(
		_on_opacity_changed
	)

	left_handed.toggled.connect(
		_on_left_handed
	)

	vibration.toggled.connect(
		_on_vibration
	)

	var refresh := Callable(
		self,
		"_refresh"
	)

	if not GameSettings.is_connected(
		"settings_changed",
		refresh
	):
		GameSettings.connect(
			"settings_changed",
			refresh
		)

	_refresh()


func _refresh() -> void:
	syncing = true

	joystick.value = GameSettings.joystick_scale
	opacity.value = GameSettings.button_opacity

	left_handed.button_pressed = (
		GameSettings.left_handed
	)

	vibration.button_pressed = (
		GameSettings.vibration_enabled
	)

	_update_labels()
	syncing = false


func _update_labels() -> void:
	joystick_value.text = "%d%%" % roundi(
		joystick.value * 100.0
	)

	opacity_value.text = "%d%%" % roundi(
		opacity.value * 100.0
	)


func _on_joystick_changed(value: float) -> void:
	if syncing:
		return

	GameSettings.set_value(
		SettingsKey.JOYSTICK_SCALE,
		value
	)

	_update_labels()


func _on_opacity_changed(value: float) -> void:
	if syncing:
		return

	GameSettings.set_value(
		SettingsKey.BUTTON_OPACITY,
		value
	)

	_update_labels()


func _on_left_handed(value: bool) -> void:
	if syncing:
		return

	GameSettings.set_value(
		SettingsKey.LEFT_HANDED,
		value
	)


func _on_vibration(value: bool) -> void:
	if syncing:
		return

	GameSettings.set_value(
		SettingsKey.VIBRATION,
		value
	)