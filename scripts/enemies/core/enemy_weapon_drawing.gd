class_name EnemyWeaponDrawing
extends RefCounted

static func draw(
	canvas: Node2D,
	definition: EnemyDefinition,
	hand: Vector2,
	progress: float
) -> void:
	match definition.kind:
		EnemyKind.SPEARMAN:
			_draw_spear(canvas, hand, progress)

		EnemyKind.ARCHER:
			_draw_bow(canvas, hand, progress)

		EnemyKind.HEAVY:
			_draw_sword(canvas, hand, progress, 40.0, 7.0)

		EnemyKind.CAPTAIN:
			_draw_sword(canvas, hand, progress, 50.0, 8.0)

		_:
			_draw_sword(canvas, hand, progress, 28.0, 4.0)

static func _draw_sword(
	canvas: Node2D,
	hand: Vector2,
	progress: float,
	length: float,
	width: float
) -> void:
	canvas.draw_set_transform(
		hand,
		_sword_angle(progress),
		Vector2.ONE
	)

	canvas.draw_line(
		Vector2(-5.0, 0.0),
		Vector2(4.0, 0.0),
		Color("70502d"),
		6.0,
		true
	)

	canvas.draw_line(
		Vector2(4.0, 0.0),
		Vector2(length, 0.0),
		Color("d9e1e5"),
		width,
		true
	)

	canvas.draw_set_transform(
		Vector2.ZERO,
		0.0,
		Vector2.ONE
	)

static func _draw_spear(
	canvas: Node2D,
	hand: Vector2,
	progress: float
) -> void:
	var thrust: float = 0.0

	if progress >= 0.0 and progress <= 1.0:
		thrust = sin(progress * PI) * 18.0

	canvas.draw_set_transform(
		hand + Vector2(thrust, 0.0),
		0.0,
		Vector2.ONE
	)

	canvas.draw_line(
		Vector2(-18.0, 0.0),
		Vector2(58.0, 0.0),
		Color("7a5331"),
		4.0,
		true
	)

	canvas.draw_colored_polygon(
		PackedVector2Array([
			Vector2(58.0, -6.0),
			Vector2(70.0, 0.0),
			Vector2(58.0, 6.0)
		]),
		Color("d7e0e4")
	)

	canvas.draw_set_transform(
		Vector2.ZERO,
		0.0,
		Vector2.ONE
	)

static func _draw_bow(
	canvas: Node2D,
	hand: Vector2,
	progress: float
) -> void:
	var pull: float = 0.0

	if progress >= 0.0 and progress <= 1.0:
		pull = clampf(progress / 0.82, 0.0, 1.0) * 13.0

	canvas.draw_set_transform(
		hand,
		0.0,
		Vector2.ONE
	)

	canvas.draw_arc(
		Vector2.ZERO,
		18.0,
		-1.15,
		1.15,
		18,
		Color("9a6938"),
		4.0,
		true
	)

	canvas.draw_line(
		Vector2(8.0, -16.0),
		Vector2(-pull, 0.0),
		Color("d5d0bb"),
		2.0,
		true
	)

	canvas.draw_line(
		Vector2(-pull, 0.0),
		Vector2(8.0, 16.0),
		Color("d5d0bb"),
		2.0,
		true
	)

	if progress >= 0.0 and progress < 0.85:
		canvas.draw_line(
			Vector2(-pull, 0.0),
			Vector2(26.0, 0.0),
			Color("b58a52"),
			2.0,
			true
		)

	canvas.draw_set_transform(
		Vector2.ZERO,
		0.0,
		Vector2.ONE
	)

static func _sword_angle(progress: float) -> float:
	if progress < 0.0:
		return 0.0

	if progress < 0.68:
		return lerpf(
			0.0,
			-1.35,
			progress / 0.68
		)

	if progress <= 1.0:
		return lerpf(
			-1.35,
			0.95,
			(progress - 0.68) / 0.32
		)

	return lerpf(
		0.95,
		0.0,
		clampf(progress - 1.0, 0.0, 1.0)
	)