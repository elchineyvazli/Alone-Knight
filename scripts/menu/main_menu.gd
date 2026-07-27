extends Control

@onready var navigation: Control = $Navigation
@onready var stats: Control = $Stats
@onready var background: Control = $Background
@onready var showcase: MenuCharacterShowcase = $CharacterShowcase
@onready var play_button: Button = $Navigation/Actions/Play
@onready var play_signal: MenuPlaySignal = $Navigation/Actions/PlaySignal
@onready var equipment_button: Button = $Navigation/Actions/Equipment
@onready var profile_button: Button = $Navigation/Actions/Profile
@onready var settings_button: Button = $Navigation/Actions/Settings
@onready var google_button: Button = $Navigation/AccountBlock/GoogleSignIn

var navigation_controller := MainMenuNavigationController.new()
var stats_controller := MainMenuStatsController.new()
var responsive_layout := MenuResponsiveLayout.new()


func _ready() -> void:
	AudioService.play_menu_music()
	var buttons: Array[Button] = [
		play_button, equipment_button, profile_button,
		settings_button, google_button
	]
	navigation_controller.configure(
		play_button, equipment_button, profile_button,
		settings_button, google_button,
		$Navigation/AccountBlock/Account,
		$Navigation/AccountBlock/Notice
	)
	stats_controller.configure(stats)
	showcase.yaw_changed.connect(_on_showcase_yaw_changed)
	MenuButtonStyler.apply(buttons)
	stats_controller.refresh()
	responsive_layout.configure(
		self, navigation, stats, showcase,
		$WorldLine, $Version
	)
	MenuReveal.play(navigation, stats, showcase, $WorldLine)
	var intro := MenuPlayEntrance.play(play_button, play_signal)
	intro.finished.connect(_focus_play)


func _on_showcase_yaw_changed(value: float) -> void:
	background.call("set_focus_yaw", value)


func _focus_play() -> void:
	if is_instance_valid(play_button):
		play_button.grab_focus()