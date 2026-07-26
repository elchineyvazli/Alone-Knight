extends Control

const MAIN_MENU_SCENE := "res://scenes/main_menu.tscn"

@onready var back_button: Button = $Header/Back
@onready var ranks_button: Button = $Header/Ranks
@onready var google_button: Button = $Header/GoogleSignIn
@onready var notice_label: Label = $Header/Notice
@onready var account_label: Label = $Header/Account
@onready var rank_label: Label = $Header/Rank
@onready var level_label: Label = $Header/Level
@onready var xp_bar: ProgressBar = $Header/XPBar
@onready var xp_label: Label = $Header/XPText

@onready var lifetime_label: Label = $Records/Card/Lifetime
@onready var runs_label: Label = $Records/Card/Runs
@onready var best_run_label: Label = $Records/Card/BestRun
@onready var best_time_label: Label = $Records/Card/BestTime
@onready var captains_label: Label = $Records/Card/Captains

@onready var weapon_label: Label = $Loadout/Card/Weapon
@onready var shield_label: Label = $Loadout/Card/Shield
@onready var armor_label: Label = $Loadout/Card/Armor
@onready var helmet_label: Label = $Loadout/Card/Helmet
@onready var cape_label: Label = $Loadout/Card/Cape
@onready var rank_gallery: Control = $RankGallery


func _ready() -> void:
	back_button.pressed.connect(_on_back_pressed)
	ranks_button.pressed.connect(_open_rank_gallery)
	google_button.pressed.connect(_on_google_pressed)

	var refresh_callable := Callable(self, "_refresh")

	if not GameSave.is_connected(
		"save_changed",
		refresh_callable
	):
		GameSave.connect(
			"save_changed",
			refresh_callable
		)

	MenuButtonStyler.apply([
		back_button,
		ranks_button,
		google_button
	])

	_style_xp_bar()
	_refresh()
	back_button.grab_focus()


func _refresh() -> void:
	var required: int = ProfileData.xp_requirement()

	rank_label.text = ProfileData.rank_name()
	level_label.text = "LEVEL %d" % int(GameSave.level)
	xp_bar.value = ProfileData.xp_percent()

	if required <= 0:
		xp_label.text = "MAX LEVEL"
	else:
		xp_label.text = "%d / %d XP" % [
			int(GameSave.current_xp),
			required
		]

	account_label.text = (
		"GUEST WARRIOR\n"
		+ "LOCAL SAVE ACTIVE"
	)

	lifetime_label.text = (
		"LIFETIME KILLS\n%d"
		% int(GameSave.lifetime_kills)
	)
	runs_label.text = (
		"RUNS COMPLETED\n%d"
		% int(GameSave.total_runs)
	)
	best_run_label.text = (
		"BEST RUN\n%d KILLS"
		% int(GameSave.best_run_kills)
	)
	best_time_label.text = (
		"LONGEST STAND\n%s"
		% ProfileData.format_time(
			float(GameSave.best_survival_time)
		)
	)
	captains_label.text = (
		"CAPTAINS DEFEATED\n%d"
		% int(GameSave.captain_kills)
	)

	_set_equipment_labels()


func _set_equipment_labels() -> void:
	weapon_label.text = _equipment_line(
		"WEAPON", EquipmentSlot.WEAPON
	)
	shield_label.text = _equipment_line(
		"SHIELD", EquipmentSlot.SHIELD
	)
	armor_label.text = _equipment_line(
		"ARMOR", EquipmentSlot.ARMOR
	)
	helmet_label.text = _equipment_line(
		"HELMET", EquipmentSlot.HELMET
	)
	cape_label.text = _equipment_line(
		"CAPE", EquipmentSlot.CAPE
	)


func _equipment_line(
	title: String,
	slot: StringName
) -> String:
	return "%s\n%s" % [
		title,
		ProfileData.equipment_name(slot)
	]


func _open_rank_gallery() -> void:
	rank_gallery.call("open")


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file(
		MAIN_MENU_SCENE
	)


func _on_google_pressed() -> void:
	notice_label.text = (
		"GOOGLE SIGN-IN WILL BE CONNECTED "
		+ "IN THE ACCOUNT STEP"
	)


func _style_xp_bar() -> void:
	xp_bar.min_value = 0.0
	xp_bar.max_value = 100.0
	xp_bar.show_percentage = false

	var background := StyleBoxFlat.new()
	background.bg_color = Color(
		0.018, 0.026, 0.034, 0.96
	)

	var fill := StyleBoxFlat.new()
	fill.bg_color = Color(
		0.22, 0.60, 0.91, 1.0
	)

	for style: StyleBoxFlat in [background, fill]:
		style.corner_radius_top_left = 7
		style.corner_radius_top_right = 7
		style.corner_radius_bottom_left = 7
		style.corner_radius_bottom_right = 7

	xp_bar.add_theme_stylebox_override(
		"background", background
	)
	xp_bar.add_theme_stylebox_override(
		"fill", fill
	)