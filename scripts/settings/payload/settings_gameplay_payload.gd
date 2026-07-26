class_name SettingsGameplayPayload
extends RefCounted


static func apply_to(
	target: Object,
	payload: Dictionary,
	defaults: Dictionary
) -> void:
	target.set(
		"blood_effects_enabled",
		_bool_value(
			payload,
			defaults,
			SettingsKey.BLOOD_EFFECTS
		)
	)
	target.set(
		"battle_cries_enabled",
		_bool_value(
			payload,
			defaults,
			SettingsKey.BATTLE_CRIES
		)
	)
	target.set(
		"enemy_health_bars_enabled",
		_bool_value(
			payload,
			defaults,
			SettingsKey.ENEMY_HEALTH_BARS
		)
	)
	target.set(
		"camera_shake_enabled",
		_bool_value(
			payload,
			defaults,
			SettingsKey.CAMERA_SHAKE
		)
	)


static func from(source: Object) -> Dictionary:
	return {
		SettingsKey.BLOOD_EFFECTS:
			bool(source.get("blood_effects_enabled")),
		SettingsKey.BATTLE_CRIES:
			bool(source.get("battle_cries_enabled")),
		SettingsKey.ENEMY_HEALTH_BARS:
			bool(source.get("enemy_health_bars_enabled")),
		SettingsKey.CAMERA_SHAKE:
			bool(source.get("camera_shake_enabled"))
	}


static func _bool_value(
	payload: Dictionary,
	defaults: Dictionary,
	key: StringName
) -> bool:
	return bool(
		payload.get(
			key,
			defaults.get(key)
		)
	)