extends Control

@onready var master: HSlider = $Card/Master
@onready var music: HSlider = $Card/Music
@onready var effects: HSlider = $Card/Effects

@onready var master_value: Label = $Card/MasterValue
@onready var music_value: Label = $Card/MusicValue
@onready var effects_value: Label = $Card/EffectsValue

var syncing: bool = false


func _ready() -> void:
	master.value_changed.connect(
		_on_master_changed
	)

	music.value_changed.connect(
		_on_music_changed
	)

	effects.value_changed.connect(
		_on_effects_changed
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

	master.value = GameSettings.master_volume
	music.value = GameSettings.music_volume
	effects.value = GameSettings.effects_volume

	_update_labels()
	syncing = false


func _update_labels() -> void:
	master_value.text = _percent(master.value)
	music_value.text = _percent(music.value)
	effects_value.text = _percent(effects.value)


func _percent(value: float) -> String:
	return "%d%%" % roundi(
		value * 100.0
	)


func _on_master_changed(value: float) -> void:
	if syncing:
		return

	GameSettings.set_value(
		SettingsKey.MASTER_VOLUME,
		value
	)

	_update_labels()


func _on_music_changed(value: float) -> void:
	if syncing:
		return

	GameSettings.set_value(
		SettingsKey.MUSIC_VOLUME,
		value
	)

	_update_labels()


func _on_effects_changed(value: float) -> void:
	if syncing:
		return

	GameSettings.set_value(
		SettingsKey.EFFECTS_VOLUME,
		value
	)

	_update_labels()