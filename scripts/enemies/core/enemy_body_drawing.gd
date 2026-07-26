class_name EnemyBodyDrawing
extends RefCounted

static func draw(
	canvas: Node2D,
	definition: EnemyDefinition,
	stride: float,
	hit_flash: bool
) -> Vector2:
	var armor: Color = definition.armor_color

	if hit_flash:
		armor = Color.WHITE

	_draw_shadow(canvas)
	_draw_cape(canvas, definition)
	_draw_legs(canvas, definition, stride)
	_draw_body(canvas, definition, armor)

	return _draw_arm(canvas, definition, stride)

static func _draw_shadow(canvas: Node2D) -> void:
	canvas.draw_set_transform(
		Vector2(-2.0, 10.0),
		0.0,
		Vector2(1.35, 0.58)
	)

	canvas.draw_circle(
		Vector2.ZERO,
		18.0,
		Color(0.0, 0.0, 0.0, 0.28)
	)

	canvas.draw_set_transform(
		Vector2.ZERO,
		0.0,
		Vector2.ONE
	)

static func _draw_cape(
	canvas: Node2D,
	definition: EnemyDefinition
) -> void:
	if definition.cape_color.a <= 0.0:
		return

	canvas.draw_colored_polygon(
		PackedVector2Array([
			Vector2(-5.0, -13.0),
			Vector2(-30.0, -17.0),
			Vector2(-35.0, 0.0),
			Vector2(-30.0, 17.0),
			Vector2(-5.0, 13.0)
		]),
		definition.cape_color
	)

static func _draw_legs(
	canvas: Node2D,
	definition: EnemyDefinition,
	stride: float
) -> void:
	canvas.draw_line(
		Vector2(-7.0, -2.0),
		Vector2(-22.0, -7.0 + stride),
		definition.accent_color.darkened(0.18),
		6.0,
		true
	)

	canvas.draw_line(
		Vector2(-7.0, 5.0),
		Vector2(-22.0, 11.0 - stride),
		definition.accent_color,
		6.0,
		true
	)

static func _draw_body(
	canvas: Node2D,
	definition: EnemyDefinition,
	armor: Color
) -> void:
	canvas.draw_circle(Vector2.ZERO, 19.0, armor)

	canvas.draw_line(
		Vector2(-10.0, 0.0),
		Vector2(10.0, 0.0),
		definition.accent_color,
		4.0,
		true
	)

	canvas.draw_circle(
		Vector2(13.0, 0.0),
		10.0,
		definition.skin_color
	)

static func _draw_arm(
	canvas: Node2D,
	definition: EnemyDefinition,
	stride: float
) -> Vector2:
	var hand := Vector2(
		23.0,
		15.0 - stride * 0.35
	)

	canvas.draw_line(
		Vector2(5.0, 9.0),
		hand,
		definition.accent_color,
		6.0,
		true
	)

	return hand