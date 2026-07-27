class_name ProfileAvatarFrame
extends Control

var linked := false
var loading := false
var has_photo := false
var phase := 0.0


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	set_process(false)


func set_state(
	is_linked: bool,
	is_loading: bool,
	photo_ready: bool
) -> void:
	linked = is_linked
	loading = is_loading
	has_photo = photo_ready
	set_process(loading)
	queue_redraw()


func _process(delta: float) -> void:
	phase += delta
	queue_redraw()


func _draw() -> void:
	var center := size * 0.5
	var accent := (
		Color(0.28, 0.78, 0.50, 0.96)
		if linked
		else Color(0.92, 0.59, 0.20, 0.88)
	)
	draw_circle(center, 30.0, Color(0.025, 0.036, 0.043, 1.0))
	draw_arc(center, 29.0, 0.0, TAU, 40, accent, 2.0, true)
	if has_photo:
		draw_arc(
			center, 25.5, -1.2, 1.2, 18,
			Color(1.0, 0.88, 0.58, 0.45), 1.0, true
		)
	if loading:
		draw_arc(
			center, 34.0, phase * 2.8, phase * 2.8 + 1.8,
			24, Color(1.0, 0.76, 0.34, 1.0), 3.0, true
		)
