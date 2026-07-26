class_name SettingsPayload
extends RefCounted


static func apply_to(
	target: Object,
	payload: Dictionary
) -> void:
	var defaults: Dictionary = SettingsKey.defaults()

	SettingsAudioPayload.apply_to(
		target,
		payload,
		defaults
	)
	SettingsGameplayPayload.apply_to(
		target,
		payload,
		defaults
	)
	SettingsControlsPayload.apply_to(
		target,
		payload,
		defaults
	)
	SettingsPerformancePayload.apply_to(
		target,
		payload,
		defaults
	)


static func from(source: Object) -> Dictionary:
	var result: Dictionary = {}

	result.merge(
		SettingsAudioPayload.from(source)
	)
	result.merge(
		SettingsGameplayPayload.from(source)
	)
	result.merge(
		SettingsControlsPayload.from(source)
	)
	result.merge(
		SettingsPerformancePayload.from(source)
	)

	return result