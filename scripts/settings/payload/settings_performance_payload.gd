class_name SettingsPerformancePayload
extends RefCounted


static func apply_to(
	target: Object,
	payload: Dictionary,
	defaults: Dictionary
) -> void:
	var fps_value: int = int(
		payload.get(
			SettingsKey.MAX_FPS,
			defaults.get(SettingsKey.MAX_FPS)
		)
	)

	target.set(
		"max_fps",
		30 if fps_value <= 30 else 60
	)
	target.set(
		"effects_quality",
		clampi(
			int(
				payload.get(
					SettingsKey.EFFECTS_QUALITY,
					defaults.get(
						SettingsKey.EFFECTS_QUALITY
					)
				)
			),
			0,
			1
		)
	)
	target.set(
		"battery_saver",
		bool(
			payload.get(
				SettingsKey.BATTERY_SAVER,
				defaults.get(
					SettingsKey.BATTERY_SAVER
				)
			)
		)
	)


static func from(source: Object) -> Dictionary:
	return {
		SettingsKey.MAX_FPS:
			int(source.get("max_fps")),
		SettingsKey.EFFECTS_QUALITY:
			int(source.get("effects_quality")),
		SettingsKey.BATTERY_SAVER:
			bool(source.get("battery_saver"))
	}