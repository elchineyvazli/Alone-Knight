extends Control

@onready var current_label: Label = $Card/Current
@onready var close_button: Button = $Card/Close
@onready var grid: GridContainer = $Card/Grid


func _ready() -> void:
	visible = false
	close_button.pressed.connect(close)

	MenuButtonStyler.apply([
		close_button
	])

	var refresh_callable := Callable(
		self,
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


func open() -> void:
	visible = true
	refresh()
	close_button.grab_focus()


func close() -> void:
	visible = false


func refresh() -> void:
	RankStorage.sync_with_progress()

	current_label.text = (
		"ACTIVE TITLE: "
		+ ProfileData.rank_name()
	)

	for child: Node in grid.get_children():
		child.queue_free()

	for rank: Dictionary in RankCatalog.all():
		grid.add_child(_create_card(rank))


func _create_card(rank: Dictionary) -> Control:
	var unlocked: bool = RankStorage.is_unlocked(
		StringName(rank["id"])
	)

	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(394.0, 96.0)

	var style := StyleBoxFlat.new()
	style.bg_color = (
		Color(0.12, 0.10, 0.06, 0.98)
		if unlocked
		else Color(0.035, 0.045, 0.052, 0.96)
	)
	style.border_color = (
		Color(0.95, 0.72, 0.32, 0.95)
		if unlocked
		else Color(0.24, 0.29, 0.32, 0.78)
	)
	style.border_width_left = 1
	style.border_width_top = 1
	style.border_width_right = 1
	style.border_width_bottom = 1
	style.corner_radius_top_left = 6
	style.corner_radius_top_right = 6
	style.corner_radius_bottom_left = 6
	style.corner_radius_bottom_right = 6
	panel.add_theme_stylebox_override("panel", style)

	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 3)
	panel.add_child(box)

	var title := Label.new()
	title.text = String(rank["title"])
	title.add_theme_font_size_override("font_size", 17)
	title.add_theme_color_override(
		"font_color",
		Color(0.98, 0.80, 0.43, 1.0)
		if unlocked
		else Color(0.58, 0.63, 0.66, 1.0)
	)
	box.add_child(title)

	var progress := Label.new()
	progress.text = (
		"UNLOCKED"
		if unlocked
		else RankCatalog.progress_text(
			rank,
			int(GameSave.lifetime_kills),
			int(GameSave.captain_kills)
		)
	)
	progress.add_theme_font_size_override("font_size", 12)
	box.add_child(progress)

	var description := Label.new()
	description.text = String(rank["description"])
	description.add_theme_font_size_override("font_size", 12)
	description.add_theme_color_override(
		"font_color",
		Color(0.72, 0.77, 0.79, 1.0)
	)
	box.add_child(description)

	return panel