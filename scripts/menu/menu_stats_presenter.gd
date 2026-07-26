class_name MenuStatsPresenter
extends RefCounted

var rank_label: Label
var level_label: Label
var xp_bar: ProgressBar
var xp_label: Label
var lifetime_label: Label
var best_run_label: Label
var best_time_label: Label
var captains_label: Label


func configure(
	rank_node: Label,
	level_node: Label,
	xp_bar_node: ProgressBar,
	xp_text_node: Label,
	lifetime_node: Label,
	best_run_node: Label,
	best_time_node: Label,
	captains_node: Label
) -> void:
	rank_label = rank_node
	level_label = level_node
	xp_bar = xp_bar_node
	xp_label = xp_text_node
	lifetime_label = lifetime_node
	best_run_label = best_run_node
	best_time_label = best_time_node
	captains_label = captains_node
	_style_xp_bar()


func refresh() -> void:
	var level_value: int = int(GameSave.level)
	var xp_value: int = int(GameSave.current_xp)
	var required: int = 0

	if level_value < XpCurve.MAXIMUM_LEVEL:
		required = XpCurve.required_for(
			level_value
		)

	rank_label.text = ProfileData.rank_name()
	level_label.text = "LEVEL %d" % level_value

	if required <= 0:
		xp_bar.value = 100.0
		xp_label.text = "MAX LEVEL"
	else:
		xp_bar.value = (
			float(xp_value)
			/ float(required)
			* 100.0
		)
		xp_label.text = "%d / %d XP" % [
			xp_value,
			required
		]

	lifetime_label.text = (
		"LIFETIME KILLS                 %d"
		% int(GameSave.lifetime_kills)
	)
	best_run_label.text = (
		"BEST RUN                   %d KILLS"
		% int(GameSave.best_run_kills)
	)
	best_time_label.text = (
		"LONGEST STAND              %s"
		% _format_time(
			float(GameSave.best_survival_time)
		)
	)
	captains_label.text = (
		"CAPTAINS DEFEATED              %d"
		% int(GameSave.captain_kills)
	)


func _format_time(value: float) -> String:
	var total_seconds: int = maxi(
		int(value),
		0
	)

	return "%02d:%02d" % [
		total_seconds / 60,
		total_seconds % 60
	]


func _style_xp_bar() -> void:
	xp_bar.min_value = 0.0
	xp_bar.max_value = 100.0
	xp_bar.show_percentage = false

	xp_bar.add_theme_stylebox_override(
		"background",
		UiStyleFactory.progress_background()
	)
	xp_bar.add_theme_stylebox_override(
		"fill",
		UiStyleFactory.progress_fill()
	)