class_name ProfileDossierPresenter
extends RefCounted

var serial_label: Label
var rank_label: Label
var level_label: Label
var xp_bar: ProgressBar
var xp_label: Label
var status_label: Label
var records_panel: ProfileStatsPanel
var loadout_panel: ProfileLoadoutPanel


func configure(
	header: Control,
	identity: Control,
	records: ProfileStatsPanel,
	loadout: ProfileLoadoutPanel
) -> void:
	serial_label = header.get_node("Serial")
	rank_label = identity.get_node("Rank")
	level_label = identity.get_node("Level")
	xp_bar = identity.get_node("XPBar")
	xp_label = identity.get_node("XPText")
	status_label = identity.get_node("Status")
	records_panel = records
	loadout_panel = loadout
	_style_xp_bar()


func refresh(
	_slot: StringName = &"",
	_item_id: StringName = &""
) -> void:
	var required := ProfileData.xp_requirement()
	serial_label.text = "DOSSIER AK-%06d" % int(GameSave.lifetime_kills)
	rank_label.text = ProfileData.rank_name()
	level_label.text = "CLEARANCE LEVEL %02d" % int(GameSave.level)
	xp_bar.value = ProfileData.xp_percent()
	xp_label.text = (
		"MAXIMUM CLEARANCE"
		if required <= 0
		else "%d / %d XP" % [int(GameSave.current_xp), required]
	)
	status_label.text = "STATUS / ACTIVE    RECORD / AUTHENTIC"
	records_panel.set_values(
		int(GameSave.lifetime_kills),
		int(GameSave.total_runs),
		int(GameSave.best_run_kills),
		ProfileData.format_time(float(GameSave.best_survival_time)),
		int(GameSave.captain_kills)
	)
	loadout_panel.refresh()


func _style_xp_bar() -> void:
	xp_bar.min_value = 0.0
	xp_bar.max_value = 100.0
	xp_bar.show_percentage = false
	xp_bar.add_theme_stylebox_override(
		"background", UiStyleFactory.progress_background()
	)
	xp_bar.add_theme_stylebox_override(
		"fill", UiStyleFactory.progress_fill()
	)
