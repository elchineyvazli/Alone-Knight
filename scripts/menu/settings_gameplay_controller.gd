extends Control

@onready var blood: CheckButton = $Card/Blood
@onready var cries: CheckButton = $Card/BattleCries
@onready var bars: CheckButton = $Card/HealthBars
@onready var shake: CheckButton = $Card/CameraShake

var syncing: bool = false


func _ready() -> void:
	blood.toggled.connect(_on_blood)
	cries.toggled.connect(_on_cries)
	bars.toggled.connect(_on_bars)
	shake.toggled.connect(_on_shake)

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

	blood.button_pressed = (
		GameSettings.blood_effects_enabled
	)

	cries.button_pressed = (
		GameSettings.battle_cries_enabled
	)

	bars.button_pressed = (
		GameSettings.enemy_health_bars_enabled
	)

	shake.button_pressed = (
		GameSettings.camera_shake_enabled
	)

	syncing = false


func _on_blood(value: bool) -> void:
	_apply_setting(
		SettingsKey.BLOOD_EFFECTS,
		value
	)


func _on_cries(value: bool) -> void:
	_apply_setting(
		SettingsKey.BATTLE_CRIES,
		value
	)


func _on_bars(value: bool) -> void:
	_apply_setting(
		SettingsKey.ENEMY_HEALTH_BARS,
		value
	)


func _on_shake(value: bool) -> void:
	_apply_setting(
		SettingsKey.CAMERA_SHAKE,
		value
	)


func _apply_setting(
	key: StringName,
	value: bool
) -> void:
	if syncing:
		return

	GameSettings.set_value(
		key,
		value
	)
