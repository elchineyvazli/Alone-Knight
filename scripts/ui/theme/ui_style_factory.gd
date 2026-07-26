class_name UiStyleFactory
extends RefCounted


static func panel(
	accent: bool = false,
	strong: bool = false
) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()

	style.bg_color = (
		Color(0.014, 0.021, 0.027, 0.95)
		if strong
		else Color(0.026, 0.036, 0.044, 0.88)
	)

	style.border_color = (
		Color(0.88, 0.60, 0.23, 0.78)
		if accent
		else Color(0.31, 0.37, 0.40, 0.66)
	)

	_set_border(
		style,
		2 if accent else 1
	)
	_set_radius(style, 8)

	style.shadow_color = Color(
		0.0,
		0.0,
		0.0,
		0.62
	)
	style.shadow_size = 20
	style.shadow_offset = Vector2(0.0, 10.0)

	style.content_margin_left = 22.0
	style.content_margin_top = 22.0
	style.content_margin_right = 22.0
	style.content_margin_bottom = 22.0

	return style


static func button(
	state: StringName,
	primary: bool
) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()

	var background := Color(
		0.040,
		0.054,
		0.064,
		0.84
	)

	var border := Color(
		0.31,
		0.37,
		0.40,
		0.66
	)

	match state:
		&"hover", &"focus":
			background = Color(
				0.085,
				0.091,
				0.086,
				0.95
			)
			border = UiPalette.GOLD
		&"pressed":
			background = Color(
				0.17,
				0.085,
				0.048,
				0.98
			)
			border = Color(
				1.0,
				0.80,
				0.39,
				1.0
			)
		&"disabled":
			background = Color(
				0.03,
				0.04,
				0.05,
				0.48
			)
			border = Color(
				0.2,
				0.23,
				0.25,
				0.38
			)

	if primary:
		background = background.lightened(0.025)
		border = (
			UiPalette.GOLD
			if state != &"disabled"
			else border
		)

	style.bg_color = background
	style.border_color = border

	_set_border(
		style,
		2 if primary else 1
	)
	_set_radius(style, 6)

	style.content_margin_left = (
		25.0 if primary else 22.0
	)
	style.content_margin_right = 18.0
	style.content_margin_top = 10.0
	style.content_margin_bottom = 10.0

	return style


static func progress_background() -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = Color(
		0.006,
		0.010,
		0.014,
		0.95
	)
	style.border_color = Color(
		0.30,
		0.35,
		0.38,
		0.72
	)
	_set_border(style, 1)
	_set_radius(style, 4)
	return style


static func progress_fill() -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = UiPalette.GOLD
	style.border_color = Color(
		1.0,
		0.83,
		0.43,
		1.0
	)
	_set_border(style, 1)
	_set_radius(style, 4)
	return style


static func _set_border(
	style: StyleBoxFlat,
	width: int
) -> void:
	style.border_width_left = width
	style.border_width_top = width
	style.border_width_right = width
	style.border_width_bottom = width


static func _set_radius(
	style: StyleBoxFlat,
	radius: int
) -> void:
	style.corner_radius_top_left = radius
	style.corner_radius_top_right = radius
	style.corner_radius_bottom_left = radius
	style.corner_radius_bottom_right = radius