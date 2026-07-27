extends Control

@onready var background: Control = $Background
@onready var header: Control = $Header
@onready var identity: Control = $Identity
@onready var portrait: ProfileWarriorPortrait = $Portrait
@onready var records: ProfileStatsPanel = $Records
@onready var loadout: ProfileLoadoutPanel = $Loadout
@onready var rank_gallery: Control = $RankGallery
@onready var back_button: Button = $Header/Back
@onready var ranks_button: Button = $Identity/Ranks
@onready var account_panel: ProfileGoogleAccountView = $Header/AccountPanel
@onready var google_button: Button = $Header/AccountPanel/GoogleSignIn

var navigation := ProfileMenuNavigation.new()
var presenter := ProfileDossierPresenter.new()
var responsive_layout := ProfileDossierLayout.new()
var google_account := ProfileGoogleAccountController.new()


func _ready() -> void:
	AudioService.play_menu_music()
	navigation.configure(back_button, ranks_button, rank_gallery)
	presenter.configure(header, identity, records, loadout)
	google_account.configure(account_panel)
	portrait.yaw_changed.connect(_on_portrait_yaw_changed)
	portrait.reacted.connect(_on_portrait_reacted)
	_connect_refresh_signals()
	MenuButtonStyler.apply(
		[back_button, ranks_button, google_button],
		1
	)
	responsive_layout.configure(
		self, header, identity, portrait, records, loadout
	)
	presenter.refresh()
	var reveal := ProfileDossierReveal.play(
		header, identity, portrait, records, loadout
	)
	reveal.finished.connect(_focus_back)


func _exit_tree() -> void:
	google_account.close()


func _on_portrait_yaw_changed(value: float) -> void:
	background.call("set_focus_yaw", value)


func _on_portrait_reacted() -> void:
	background.call("pulse_character")


func _connect_refresh_signals() -> void:
	var refresh_callable := Callable(presenter, "refresh")
	if not GameSave.is_connected("save_changed", refresh_callable):
		GameSave.connect("save_changed", refresh_callable)
	if not GameSave.is_connected("equipment_changed", refresh_callable):
		GameSave.connect("equipment_changed", refresh_callable)


func _focus_back() -> void:
	if is_instance_valid(back_button):
		back_button.grab_focus()
