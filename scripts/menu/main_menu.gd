extends Control

const ARENA_SCENE := "res://scenes/main.tscn"
const EQUIPMENT_SCENE := (
	"res://scenes/menu/equipment_menu.tscn"
)
const PROFILE_SCENE := (
	"res://scenes/menu/profile_menu.tscn"
)
const SETTINGS_SCENE := (
	"res://scenes/menu/settings_menu.tscn"
)

@onready var play_button: Button = $Navigation/Play
@onready var equipment_button: Button = $Navigation/Equipment
@onready var profile_button: Button = $Navigation/Profile
@onready var settings_button: Button = $Navigation/Settings
@onready var google_button: Button = $Navigation/GoogleSignIn
@onready var account_label: Label = $Navigation/Account
@onready var notice_label: Label = $Navigation/Notice

@onready var background: Control = $Background
@onready var showcase: MenuCharacterShowcase = $CharacterShowcase

var stats_presenter := MenuStatsPresenter.new()


func _ready() -> void:
	AudioService.play_menu_music()

	play_button.pressed.connect(
		_on_play_pressed
	)
	equipment_button.pressed.connect(
		_on_equipment_pressed
	)
	profile_button.pressed.connect(
		_on_profile_pressed
	)
	settings_button.pressed.connect(
		_on_settings_pressed
	)
	google_button.pressed.connect(
		_on_google_pressed
	)

	showcase.yaw_changed.connect(
		_on_showcase_yaw_changed
	)

	stats_presenter.configure(
		$Stats/Rank,
		$Stats/Level,
		$Stats/XPBar,
		$Stats/XPText,
		$Stats/Lifetime,
		$Stats/BestRun,
		$Stats/BestTime,
		$Stats/Captains
	)

	var refresh_callable := Callable(
		stats_presenter,
		"refresh"
	)

	if not GameSave.is_connected(
		"save_changed",
		refresh_callable
	):
		GameSave.connect(
			"save_changed",
			refresh_callable
		)

	MenuButtonStyler.apply([
		play_button,
		equipment_button,
		profile_button,
		settings_button,
		google_button
	])

	account_label.text = (
		"GUEST ACCOUNT\nLOCAL SAVE ACTIVE"
	)

	stats_presenter.refresh()

	MenuReveal.play(
		$Navigation,
		$Stats,
		showcase,
		$WorldLine
	)

	play_button.grab_focus()


func _on_play_pressed() -> void:
	_open_scene(ARENA_SCENE)


func _on_equipment_pressed() -> void:
	_open_or_report(
		EQUIPMENT_SCENE,
		"ARMORY"
	)


func _on_profile_pressed() -> void:
	_open_or_report(
		PROFILE_SCENE,
		"PROFILE"
	)


func _on_settings_pressed() -> void:
	_open_or_report(
		SETTINGS_SCENE,
		"SETTINGS"
	)


func _on_google_pressed() -> void:
	notice_label.text = (
		"GOOGLE ACCOUNT LINK IS NOT ACTIVE YET"
	)


func _on_showcase_yaw_changed(
	value: float
) -> void:
	background.call(
		"set_focus_yaw",
		value
	)


func _open_or_report(
	scene_path: String,
	page_name: String
) -> void:
	if ResourceLoader.exists(scene_path):
		_open_scene(scene_path)
		return

	notice_label.text = (
		"%s PAGE IS NOT AVAILABLE"
		% page_name
	)


func _open_scene(scene_path: String) -> void:
	ScreenTransition.fade_to_scene(
		scene_path,
		0.34
	)