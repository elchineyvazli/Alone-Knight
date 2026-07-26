class_name MenuActionButton
extends Button

@export var primary: bool = false

var emphasis: float = 0.0
var target_emphasis: float = 0.0


func _ready() -> void:
	mouse_entered.connect(
		func() -> void:
			target_emphasis = 1.0
	)
	mouse_exited.connect(
		func() -> void:
			target_emphasis = 0.0
	)
	focus_entered.connect(
		func() -> void:
			target_emphasis = 1.0
	)
	focus_exited.connect(
		func() -> void:
			target_emphasis = 0.0
	)


func _process(delta: float) -> void:
	emphasis = move_toward(
		emphasis,
		target_emphasis,
		delta * 7.5
	)
	queue_redraw()


func _draw() -> void:
	var accent: Color = (
		UiPalette.GOLD
		if primary
		else UiPalette.STEEL_LIGHT
	)

	accent.a = (
		0.34
		+ emphasis * 0.56
	)

	draw_rect(
		Rect2(
			0.0,
			5.0,
			4.0 + emphasis * 3.0,
			size.y - 10.0
		),
		accent,
		true
	)

	draw_line(
		Vector2(
			18.0,
			size.y - 5.0
		),
		Vector2(
			18.0
			+ (size.x - 36.0) * emphasis,
			size.y - 5.0
		),
		accent,
		2.0,
		true
	)

	if primary:
		var corner := PackedVector2Array([
			Vector2(size.x - 22.0, 0.0),
			Vector2(size.x, 0.0),
			Vector2(size.x, 22.0)
		])

		draw_colored_polygon(
			corner,
			Color(
				accent.r,
				accent.g,
				accent.b,
				0.20 + emphasis * 0.22
			)
		)