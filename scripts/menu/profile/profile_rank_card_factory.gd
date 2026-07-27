class_name ProfileRankCardFactory
extends RefCounted


static func create(rank: Dictionary) -> Control:
	var unlocked := RankStorage.is_unlocked(StringName(rank["id"]))
	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(394.0, 96.0)
	panel.add_theme_stylebox_override("panel", _style(unlocked))
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 3)
	panel.add_child(box)
	box.add_child(_title(rank, unlocked))
	box.add_child(_progress(rank, unlocked))
	box.add_child(_description(rank))
	return panel


static func _style(unlocked: bool) -> StyleBoxFlat:
	var style := UiStyleFactory.panel(unlocked, true)
	style.bg_color = (
		Color(0.105, 0.071, 0.037, 0.98)
		if unlocked
		else Color(0.018, 0.027, 0.034, 0.98)
	)
	style.content_margin_left = 16.0
	style.content_margin_top = 12.0
	style.content_margin_right = 16.0
	style.content_margin_bottom = 12.0
	return style


static func _title(rank: Dictionary, unlocked: bool) -> Label:
	var label := Label.new()
	label.text = String(rank["title"])
	label.add_theme_font_size_override("font_size", 16)
	label.add_theme_color_override(
		"font_color",
		Color(0.98, 0.80, 0.43, 1.0)
		if unlocked
		else Color(0.55, 0.61, 0.64, 1.0)
	)
	return label


static func _progress(rank: Dictionary, unlocked: bool) -> Label:
	var label := Label.new()
	label.text = (
		"CLEARANCE GRANTED"
		if unlocked
		else RankCatalog.progress_text(
			rank,
			int(GameSave.lifetime_kills),
			int(GameSave.captain_kills)
		)
	)
	label.add_theme_font_size_override("font_size", 10)
	label.add_theme_color_override(
		"font_color",
		Color(0.89, 0.62, 0.25, 1.0)
		if unlocked
		else Color(0.48, 0.55, 0.58, 1.0)
	)
	return label


static func _description(rank: Dictionary) -> Label:
	var label := Label.new()
	label.text = String(rank["description"])
	label.add_theme_font_size_override("font_size", 11)
	label.add_theme_color_override(
		"font_color",
		Color(0.70, 0.75, 0.77, 1.0)
	)
	return label
