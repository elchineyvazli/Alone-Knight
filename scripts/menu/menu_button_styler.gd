class_name MenuButtonStyler
extends RefCounted


static func apply(
	buttons: Array[Button],
	primary_index: int = 0
) -> void:
	for index: int in range(buttons.size()):
		_style_button(
			buttons[index],
			primary_index >= 0 and index == primary_index
		)


static func _style_button(
	button: Button,
	primary: bool
) -> void:
	button.alignment = HORIZONTAL_ALIGNMENT_LEFT
	button.add_theme_color_override("font_color", UiPalette.TEXT)
	button.add_theme_color_override(
		"font_hover_color",
		Color(1.0, 0.87, 0.60, 1.0)
	)
	button.add_theme_color_override(
		"font_pressed_color",
		Color(1.0, 0.90, 0.68, 1.0)
	)
	button.add_theme_color_override(
		"font_focus_color",
		Color(1.0, 0.87, 0.60, 1.0)
	)
	for state: StringName in [
		&"normal", &"hover", &"pressed",
		&"focus", &"disabled"
	]:
		button.add_theme_stylebox_override(
			String(state),
			UiStyleFactory.button(state, primary)
		)
	UiButtonMotion.attach(button, primary)

