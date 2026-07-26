extends Control

@onready var bar: ProgressBar = $Bar
@onready var level_label: Label = $Level
@onready var xp_label: Label = $XP

@onready var level_up_banner: LevelUpBanner = (
	$"../LevelUpBanner" as LevelUpBanner
)

var progression: Node


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE

	_setup_styles()
	call_deferred("_find_progression")


func _process(_delta: float) -> void:
	if progression == null:
		_find_progression()


func _find_progression() -> void:
	var found: Node = (
		get_tree().get_first_node_in_group(
			"player_progression"
		)
	)

	if found == null:
		return

	if progression == found:
		return

	progression = found

	var changed_callable := Callable(
		self,
		"_on_progression_changed"
	)

	if not progression.is_connected(
		"changed",
		changed_callable
	):
		progression.connect(
			"changed",
			changed_callable
		)

	var level_callable := Callable(
		self,
		"_on_level_up"
	)

	if not progression.is_connected(
		"leveled_up",
		level_callable
	):
		progression.connect(
			"leveled_up",
			level_callable
		)

	_refresh()


func _refresh() -> void:
	if progression == null:
		return

	_on_progression_changed(
		int(progression.get("level")),
		int(progression.get("current_xp")),
		int(
			progression.call(
				"required_for_next"
			)
		)
	)


func _on_progression_changed(
	level_value: int,
	xp_value: int,
	required_value: int
) -> void:
	level_label.text = "LV %d" % level_value

	var maximum: int = int(
		progression.get("maximum_level")
	)

	if level_value >= maximum:
		bar.value = 100.0
		xp_label.text = "MAX LEVEL"
		return

	var ratio: float = 0.0

	if required_value > 0:
		ratio = (
			float(xp_value)
			/ float(required_value)
		)

	bar.value = ratio * 100.0

	xp_label.text = "%d / %d XP" % [
		xp_value,
		required_value
	]


func _on_level_up(new_level: int) -> void:
	if level_up_banner == null:
		return

	level_up_banner.show_level(new_level)


func _setup_styles() -> void:
	bar.min_value = 0.0
	bar.max_value = 100.0
	bar.show_percentage = false

	var background := StyleBoxFlat.new()
	background.bg_color = Color(
		0.035,
		0.045,
		0.060,
		0.94
	)

	background.corner_radius_top_left = 7
	background.corner_radius_top_right = 7
	background.corner_radius_bottom_left = 7
	background.corner_radius_bottom_right = 7

	var fill := StyleBoxFlat.new()
	fill.bg_color = Color(
		0.21,
		0.58,
		0.90,
		1.0
	)

	fill.corner_radius_top_left = 6
	fill.corner_radius_top_right = 6
	fill.corner_radius_bottom_left = 6
	fill.corner_radius_bottom_right = 6

	bar.add_theme_stylebox_override(
		"background",
		background
	)

	bar.add_theme_stylebox_override(
		"fill",
		fill
	)