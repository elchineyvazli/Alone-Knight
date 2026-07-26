class_name SettingsAudioPayload
extends RefCounted


static func apply_to(
	target: Object,
	payload: Dictionary,
	defaults: Dictionary
) -> void:
	target.set(
		"master_volume",
		_volume(
			payload,
			defaults,
			SettingsKey.MASTER_VOLUME
		)
	)
	target.set(
		"music_volume",
		_volume(
			payload,
			defaults,
			SettingsKey.MUSIC_VOLUME
		)
	)
	target.set(
		"effects_volume",
		_volume(
			payload,
			defaults,
			SettingsKey.EFFECTS_VOLUME
		)
	)
	target.set(
		"ui_volume",
		_volume(
			payload,
			defaults,
			SettingsKey.UI_VOLUME
		)
	)


static func from(source: Object) -> Dictionary:
	return {
		SettingsKey.MASTER_VOLUME:
			float(source.get("master_volume")),
		SettingsKey.MUSIC_VOLUME:
			float(source.get("music_volume")),
		SettingsKey.EFFECTS_VOLUME:
			float(source.get("effects_volume")),
		SettingsKey.UI_VOLUME:
			float(source.get("ui_volume"))
	}


static func _volume(
	payload: Dictionary,
	defaults: Dictionary,
	key: StringName
) -> float:
	return clampf(
		float(
			payload.get(
				key,
				defaults.get(key)
			)
		),
		0.0,
		1.0
	)