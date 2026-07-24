class_name PlayerReactionView
extends RefCounted

const HIT_FLASH_TIME: float = 0.13

var base_scale: Vector2 = Vector2.ONE
var base_modulate: Color = Color.WHITE
var flash_remaining: float = 0.0

func configure(visual: Node2D) -> void:
	base_scale = visual.scale
	base_modulate = visual.modulate

func tick(delta: float) -> void:
	flash_remaining = maxf(
		0.0,
		flash_remaining - delta
	)

func flash_hit() -> void:
	flash_remaining = HIT_FLASH_TIME

func rotation_offset(state: int) -> float:
	match state:
		PlayerState.KNOCKED_DOWN:
			return 1.30
		PlayerState.DEAD:
			return 1.55
		_:
			return 0.0

func visual_scale(state: int) -> Vector2:
	match state:
		PlayerState.HURT:
			return base_scale * Vector2(1.08, 0.92)
		PlayerState.KNOCKED_DOWN:
			return base_scale * Vector2(1.10, 0.72)
		PlayerState.DEAD:
			return base_scale * Vector2(1.12, 0.60)
		_:
			return base_scale

func visual_tint(state: int) -> Color:
	if state == PlayerState.DEAD:
		return base_modulate * Color(
			0.48,
			0.48,
			0.48,
			0.68
		)

	if flash_remaining > 0.0:
		return base_modulate * Color(
			1.0,
			0.48,
			0.42,
			1.0
		)

	return base_modulate

func reset() -> void:
	flash_remaining = 0.0