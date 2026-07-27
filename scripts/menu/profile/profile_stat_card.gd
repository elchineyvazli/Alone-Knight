class_name ProfileStatCard
extends Control

@export var metric: StringName = &"kills"

var title := "METRIC"
var value := "0"
var detail := "VERIFIED"
var accent := Color(0.90, 0.57, 0.19, 1.0)


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE


func set_content(
	new_title: String,
	new_value: String,
	new_detail: String,
	new_accent: Color
) -> void:
	title = new_title
	value = new_value
	detail = new_detail
	accent = new_accent
	queue_redraw()


func _draw() -> void:
	var rect := Rect2(Vector2.ZERO, size)
	draw_rect(rect, Color(0.019, 0.027, 0.033, 0.96), true)
	draw_rect(rect, Color(0.26, 0.32, 0.35, 0.58), false, 1.0)
	draw_line(Vector2(0, 0), Vector2(size.x, 0), accent, 2.0)
	ProfileMetricIcon.draw(self, metric, Vector2(17.0, 20.0), accent)
	var font := ThemeDB.fallback_font
	draw_string(
		font, Vector2(35.0, 23.0), title,
		HORIZONTAL_ALIGNMENT_LEFT, size.x - 42.0, 9,
		Color(0.55, 0.63, 0.66, 1.0)
	)
	var value_size := 15 if size.x < 105.0 else 21
	draw_string(
		font, Vector2(13.0, size.y - 24.0), value,
		HORIZONTAL_ALIGNMENT_LEFT, size.x - 20.0, value_size,
		Color(0.94, 0.96, 0.97, 1.0)
	)
	draw_string(
		font, Vector2(13.0, size.y - 8.0), detail,
		HORIZONTAL_ALIGNMENT_LEFT, size.x - 20.0, 8,
		Color(0.47, 0.54, 0.57, 1.0)
	)