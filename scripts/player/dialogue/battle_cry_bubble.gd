class_name BattleCryBubble
extends Node2D

var panel: PanelContainer
var label: Label
var tail: Polygon2D
var fade_tween: Tween

var interface_created: bool = false


func _ready() -> void:
	_ensure_interface()


func show_message(
	message: String,
	duration: float = 1.8
) -> void:
	_ensure_interface()

	if label == null:
		push_error("BattleCryBubble label could not be created.")
		return

	label.text = message
	visible = true
	scale = Vector2(0.88, 0.88)
	modulate = Color(1.0, 1.0, 1.0, 0.0)

	if fade_tween != null and fade_tween.is_valid():
		fade_tween.kill()

	fade_tween = create_tween()

	fade_tween.tween_property(
		self,
		"modulate:a",
		1.0,
		0.08
	)

	fade_tween.parallel().tween_property(
		self,
		"scale",
		Vector2.ONE,
		0.12
	)

	fade_tween.chain().tween_interval(duration)

	fade_tween.tween_property(
		self,
		"modulate:a",
		0.0,
		0.22
	)

	fade_tween.tween_callback(
		Callable(self, "_hide_bubble")
	)


func _ensure_interface() -> void:
	if interface_created:
		return

	interface_created = true
	z_index = 100

	_create_panel()
	_create_tail()

	visible = false


func _create_panel() -> void:
	panel = PanelContainer.new()
	panel.position = Vector2(-130.0, -72.0)
	panel.custom_minimum_size = Vector2(260.0, 64.0)
	panel.mouse_filter = Control.MOUSE_FILTER_IGNORE

	var style := StyleBoxFlat.new()
	style.bg_color = Color(0.05, 0.06, 0.08, 0.92)
	style.border_color = Color(0.85, 0.88, 0.92, 0.95)

	style.border_width_left = 2
	style.border_width_right = 2
	style.border_width_top = 2
	style.border_width_bottom = 2

	style.corner_radius_top_left = 13
	style.corner_radius_top_right = 13
	style.corner_radius_bottom_left = 13
	style.corner_radius_bottom_right = 13

	panel.add_theme_stylebox_override(
		"panel",
		style
	)

	label = Label.new()
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART

	label.add_theme_font_size_override(
		"font_size",
		17
	)

	label.add_theme_color_override(
		"font_color",
		Color.WHITE
	)

	label.add_theme_color_override(
		"font_outline_color",
		Color.BLACK
	)

	label.add_theme_constant_override(
		"outline_size",
		4
	)

	panel.add_child(label)
	add_child(panel)


func _create_tail() -> void:
	tail = Polygon2D.new()

	tail.polygon = PackedVector2Array([
		Vector2(-11.0, -9.0),
		Vector2(11.0, -9.0),
		Vector2(0.0, 7.0)
	])

	tail.color = Color(
		0.05,
		0.06,
		0.08,
		0.92
	)

	add_child(tail)


func _hide_bubble() -> void:
	visible = false
