class_name SettingsRuntime
extends RefCounted


static func apply(settings: Object) -> void:
	AudioBusSetup.ensure()

	_set_bus_volume(
		"Master",
		float(settings.get("master_volume"))
	)
	_set_bus_volume(
		"Music",
		float(settings.get("music_volume"))
	)
	_set_bus_volume(
		"SFX",
		float(settings.get("effects_volume"))
	)
	_set_bus_volume(
		"UI",
		float(settings.get("ui_volume"))
	)

	var battery: bool = bool(
		settings.get("battery_saver")
	)

	Engine.max_fps = (
		30
		if battery
		else int(settings.get("max_fps"))
	)


static func effect_scale(settings: Object) -> float:
	if bool(settings.get("battery_saver")):
		return 0.45

	if int(settings.get("effects_quality")) <= 0:
		return 0.65

	return 1.0


static func vibrate(
	settings: Object,
	duration_ms: int,
	strength: float
) -> void:
	if not bool(
		settings.get("vibration_enabled")
	):
		return

	Input.vibrate_handheld(
		duration_ms,
		clampf(strength, 0.0, 1.0)
	)


static func _set_bus_volume(
	bus_name: String,
	linear_value: float
) -> void:
	var index: int = AudioServer.get_bus_index(
		bus_name
	)

	if index < 0:
		return

	var value: float = clampf(
		linear_value,
		0.0,
		1.0
	)

	AudioServer.set_bus_mute(
		index,
		value <= 0.001
	)
	AudioServer.set_bus_volume_db(
		index,
		linear_to_db(
			maxf(value, 0.001)
		)
	)