class_name SettingsControlsPayload
extends RefCounted


static func apply_to(
	target: Object,
	payload: Dictionary,
	defaults: Dictionary
) -> void:
	target.set(
		"joystick_scale",
		clampf(
			float(
				payload.get(
					SettingsKey.JOYSTICK_SCALE,
					defaults.get(
						SettingsKey.JOYSTICK_SCALE
					)
				)
			),
			0.80,
			1.25
		)
	)
	target.set(
		"button_opacity",
		clampf(
			float(
				payload.get(
					SettingsKey.BUTTON_OPACITY,
					defaults.get(
						SettingsKey.BUTTON_OPACITY
					)
				)
			),
			0.45,
			1.0
		)
	)
	target.set(
		"left_handed",
		bool(
			payload.get(
				SettingsKey.LEFT_HANDED,
				defaults.get(
					SettingsKey.LEFT_HANDED
				)
			)
		)
	)
	target.set(
		"vibration_enabled",
		bool(
			payload.get(
				SettingsKey.VIBRATION,
				defaults.get(
					SettingsKey.VIBRATION
				)
			)
		)
	)


static func from(source: Object) -> Dictionary:
	return {
		SettingsKey.JOYSTICK_SCALE:
			float(source.get("joystick_scale")),
		SettingsKey.BUTTON_OPACITY:
			float(source.get("button_opacity")),
		SettingsKey.LEFT_HANDED:
			bool(source.get("left_handed")),
		SettingsKey.VIBRATION:
			bool(source.get("vibration_enabled"))
	}