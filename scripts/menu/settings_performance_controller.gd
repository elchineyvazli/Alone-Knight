extends Control

@onready var frame_rate: OptionButton = $Card/FrameRate
@onready var quality: OptionButton = $Card/Quality
@onready var battery: CheckButton = $Card/BatterySaver

var syncing: bool = false


func _ready() -> void:
	frame_rate.clear()
	frame_rate.add_item("30 FPS")
	frame_rate.add_item("60 FPS")

	quality.clear()
	quality.add_item("LOW")
	quality.add_item("HIGH")

	frame_rate.item_selected.connect(
		_on_frame_selected
	)

	quality.item_selected.connect(
		_on_quality_selected
	)

	battery.toggled.connect(
		_on_battery_toggled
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

	frame_rate.select(
		0 if GameSettings.max_fps <= 30 else 1
	)

	quality.select(
		clampi(
			GameSettings.effects_quality,
			0,
			1
		)
	)

	battery.button_pressed = (
		GameSettings.battery_saver
	)

	syncing = false


func _on_frame_selected(index: int) -> void:
	if syncing:
		return

	GameSettings.set_value(
		SettingsKey.MAX_FPS,
		30 if index == 0 else 60
	)


func _on_quality_selected(index: int) -> void:
	if syncing:
		return

	GameSettings.set_value(
		SettingsKey.EFFECTS_QUALITY,
		index
	)


func _on_battery_toggled(value: bool) -> void:
	if syncing:
		return

	GameSettings.set_value(
		SettingsKey.BATTERY_SAVER,
		value
	)