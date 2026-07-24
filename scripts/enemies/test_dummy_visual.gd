extends Node2D

var hit_flash: float = 0.0
var attack_progress: float = -1.0
var walk_phase: float = 0.0
var move_ratio: float = 0.0

func flash_hit() -> void:
	hit_flash = 0.12
	queue_redraw()

func set_attack_progress(value: float) -> void:
	attack_progress = value
	queue_redraw()

func update_locomotion(
	speed: float,
	maximum_speed: float,
	delta: float
) -> void:
	move_ratio = clampf(
		speed / maxf(maximum_speed, 1.0),
		0.0,
		1.0
	)

	walk_phase += delta * 10.0 * move_ratio
	queue_redraw()

func _process(delta: float) -> void:
	if hit_flash <= 0.0:
		return

	hit_flash = maxf(0.0, hit_flash - delta)
	queue_redraw()

func _draw() -> void:
	var armor: Color = Color("8e9aa3")

	if hit_flash > 0.0:
		armor = Color.WHITE

	var stride: float = (
		sin(walk_phase) * 7.0 * move_ratio
	)

	_draw_shadow()
	_draw_legs(stride)
	_draw_body(armor)

	var hand: Vector2 = _draw_weapon_arm(stride)
	_draw_sword(hand)

func _draw_shadow() -> void:
	draw_set_transform(
		Vector2(-2.0, 10.0),
		0.0,
		Vector2(1.35, 0.58)
	)
	draw_circle(
		Vector2.ZERO,
		18.0,
		Color(0.0, 0.0, 0.0, 0.28)
	)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)

func _draw_legs(stride: float) -> void:
	draw_line(
		Vector2(-7.0, -2.0),
		Vector2(-22.0, -7.0 + stride),
		Color("36434a"),
		6.0,
		true
	)
	draw_line(
		Vector2(-7.0, 5.0),
		Vector2(-22.0, 11.0 - stride),
		Color("46545b"),
		6.0,
		true
	)

func _draw_body(color: Color) -> void:
	draw_circle(Vector2.ZERO, 19.0, color)
	draw_circle(
		Vector2(13.0, 0.0),
		10.0,
		Color("c8b29a")
	)

func _draw_weapon_arm(stride: float) -> Vector2:
	var hand: Vector2 = Vector2(
		23.0,
		15.0 - stride * 0.35
	)

	draw_line(
		Vector2(5.0, 9.0),
		hand,
		Color("5d6970"),
		6.0,
		true
	)

	return hand

func _draw_sword(hand: Vector2) -> void:
	draw_set_transform(
		hand,
		_sword_angle(),
		Vector2.ONE
	)

	draw_line(
		Vector2(-4.0, 0.0),
		Vector2(3.0, 0.0),
		Color("70502d"),
		6.0,
		true
	)
	draw_line(
		Vector2(3.0, 0.0),
		Vector2(27.0, 0.0),
		Color("d9e1e5"),
		4.0,
		true
	)

	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)

func _sword_angle() -> float:
	if attack_progress < 0.0:
		return 0.0

	if attack_progress < 0.68:
		return lerpf(
			0.0,
			-1.35,
			attack_progress / 0.68
		)

	if attack_progress <= 1.0:
		return lerpf(
			-1.35,
			0.95,
			(attack_progress - 0.68) / 0.32
		)

	var recovery: float = clampf(
		attack_progress - 1.0,
		0.0,
		1.0
	)

	return lerpf(0.95, 0.0, recovery)