class_name WorldDropVisual
extends Node2D

var drop_kind: int = DropKind.HEALTH_POTION


func configure(kind: int) -> void:
	drop_kind = kind
	queue_redraw()


func _draw() -> void:
	match drop_kind:
		DropKind.BERSERK_SHARD:
			_draw_berserk_shard()

		_:
			_draw_health_potion()


func _draw_health_potion() -> void:
	draw_circle(
		Vector2.ZERO,
		15.0,
		Color(0.08, 0.10, 0.12, 0.90)
	)

	draw_rect(
		Rect2(-9.0, -10.0, 18.0, 22.0),
		Color(0.70, 0.06, 0.08, 1.0),
		true
	)

	draw_rect(
		Rect2(-5.0, -16.0, 10.0, 7.0),
		Color(0.78, 0.68, 0.46, 1.0),
		true
	)

	draw_line(
		Vector2(-5.0, 1.0),
		Vector2(5.0, 1.0),
		Color.WHITE,
		3.0,
		true
	)

	draw_line(
		Vector2.ZERO,
		Vector2(0.0, 7.0),
		Color.WHITE,
		3.0,
		true
	)


func _draw_berserk_shard() -> void:
	var points := PackedVector2Array([
		Vector2(0.0, -18.0),
		Vector2(12.0, -5.0),
		Vector2(7.0, 15.0),
		Vector2(-8.0, 13.0),
		Vector2(-13.0, -4.0)
	])

	draw_colored_polygon(
		points,
		Color(0.85, 0.15, 0.06, 1.0)
	)

	draw_polyline(
		PackedVector2Array([
			points[0],
			points[1],
			points[2],
			points[3],
			points[4],
			points[0]
		]),
		Color(1.0, 0.72, 0.25, 1.0),
		3.0,
		true
	)

	draw_line(
		Vector2(-3.0, -10.0),
		Vector2(3.0, 9.0),
		Color(1.0, 0.90, 0.55, 0.85),
		3.0,
		true
	)