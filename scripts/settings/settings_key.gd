class_name SettingsKey
extends RefCounted

const MASTER_VOLUME: StringName = &"master_volume"
const MUSIC_VOLUME: StringName = &"music_volume"
const EFFECTS_VOLUME: StringName = &"effects_volume"
const UI_VOLUME: StringName = &"ui_volume"

const BLOOD_EFFECTS: StringName = &"blood_effects"
const BATTLE_CRIES: StringName = &"battle_cries"
const ENEMY_HEALTH_BARS: StringName = &"enemy_health_bars"
const CAMERA_SHAKE: StringName = &"camera_shake"

const JOYSTICK_SCALE: StringName = &"joystick_scale"
const BUTTON_OPACITY: StringName = &"button_opacity"
const LEFT_HANDED: StringName = &"left_handed"
const VIBRATION: StringName = &"vibration"

const MAX_FPS: StringName = &"max_fps"
const EFFECTS_QUALITY: StringName = &"effects_quality"
const BATTERY_SAVER: StringName = &"battery_saver"


static func defaults() -> Dictionary:
	return {
		MASTER_VOLUME: 1.0,
		MUSIC_VOLUME: 0.80,
		EFFECTS_VOLUME: 0.90,
		UI_VOLUME: 0.85,
		BLOOD_EFFECTS: true,
		BATTLE_CRIES: true,
		ENEMY_HEALTH_BARS: true,
		CAMERA_SHAKE: true,
		JOYSTICK_SCALE: 1.0,
		BUTTON_OPACITY: 0.90,
		LEFT_HANDED: false,
		VIBRATION: true,
		MAX_FPS: 60,
		EFFECTS_QUALITY: 1,
		BATTERY_SAVER: false
	}