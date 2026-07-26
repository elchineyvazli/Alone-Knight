extends Node

signal settings_changed

const SETTINGS_PATH := (
	"user://alone_knight_settings.cfg"
)

var master_volume: float = 1.0
var music_volume: float = 0.80
var effects_volume: float = 0.90
var ui_volume: float = 0.85

var blood_effects_enabled: bool = true
var battle_cries_enabled: bool = true
var enemy_health_bars_enabled: bool = true
var camera_shake_enabled: bool = true

var joystick_scale: float = 1.0
var button_opacity: float = 0.90
var left_handed: bool = false
var vibration_enabled: bool = true

var max_fps: int = 60
var effects_quality: int = 1
var battery_saver: bool = false


func _ready() -> void:
	load_settings()
	apply_runtime()


func set_value(
	key: StringName,
	value: Variant
) -> void:
	match key:
		SettingsKey.MASTER_VOLUME:
			master_volume = _volume(value)
		SettingsKey.MUSIC_VOLUME:
			music_volume = _volume(value)
		SettingsKey.EFFECTS_VOLUME:
			effects_volume = _volume(value)
		SettingsKey.UI_VOLUME:
			ui_volume = _volume(value)
		SettingsKey.BLOOD_EFFECTS:
			blood_effects_enabled = bool(value)
		SettingsKey.BATTLE_CRIES:
			battle_cries_enabled = bool(value)
		SettingsKey.ENEMY_HEALTH_BARS:
			enemy_health_bars_enabled = bool(value)
		SettingsKey.CAMERA_SHAKE:
			camera_shake_enabled = bool(value)
		SettingsKey.JOYSTICK_SCALE:
			joystick_scale = clampf(
				float(value),
				0.80,
				1.25
			)
		SettingsKey.BUTTON_OPACITY:
			button_opacity = clampf(
				float(value),
				0.45,
				1.0
			)
		SettingsKey.LEFT_HANDED:
			left_handed = bool(value)
		SettingsKey.VIBRATION:
			vibration_enabled = bool(value)
		SettingsKey.MAX_FPS:
			max_fps = 30 if int(value) <= 30 else 60
		SettingsKey.EFFECTS_QUALITY:
			effects_quality = clampi(
				int(value),
				0,
				1
			)
		SettingsKey.BATTERY_SAVER:
			battery_saver = bool(value)
		_:
			return

	apply_runtime()
	save_now()
	settings_changed.emit()


func reset_defaults() -> void:
	SettingsPayload.apply_to(
		self,
		SettingsKey.defaults()
	)

	apply_runtime()
	save_now()
	settings_changed.emit()


func load_settings() -> void:
	var result: Dictionary = (
		SettingsStorage.load_payload(
			SETTINGS_PATH
		)
	)

	var error: Error = result.get(
		"error",
		ERR_CANT_OPEN
	)

	if error == ERR_FILE_NOT_FOUND:
		SettingsPayload.apply_to(
			self,
			SettingsKey.defaults()
		)
		save_now()
		return

	if error != OK:
		push_warning(
			"Settings could not be loaded: %s"
			% error
		)
		SettingsPayload.apply_to(
			self,
			SettingsKey.defaults()
		)
		return

	var payload: Dictionary = result.get(
		"payload",
		{}
	)

	if payload.is_empty():
		payload = SettingsKey.defaults()

	SettingsPayload.apply_to(
		self,
		payload
	)


func save_now() -> void:
	var error: Error = (
		SettingsStorage.save_payload(
			SETTINGS_PATH,
			SettingsPayload.from(self)
		)
	)

	if error != OK:
		push_error(
			"Settings could not be saved: %s"
			% error
		)


func apply_runtime() -> void:
	SettingsRuntime.apply(self)


func effect_scale() -> float:
	return SettingsRuntime.effect_scale(self)


func vibrate(
	duration_ms: int = 24,
	strength: float = 0.35
) -> void:
	SettingsRuntime.vibrate(
		self,
		duration_ms,
		strength
	)


func _volume(value: Variant) -> float:
	return clampf(
		float(value),
		0.0,
		1.0
	)