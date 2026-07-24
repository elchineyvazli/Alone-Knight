class_name EnemyDamageReaction
extends RefCounted

var knockback_velocity: Vector2 = Vector2.ZERO
var stagger_remaining: float = 0.0
var knockdown_remaining: float = 0.0
var was_knocked_down: bool = false

func receive(
	info: DamageInfo,
	attack: Node,
	visual: Node2D
) -> void:
	knockback_velocity = info.direction * info.knockback

	if attack != null and attack.has_method("cancel"):
		attack.call(
			"cancel",
			maxf(info.stun_time, 0.18)
		)

	visual.call("flash_hit")

	if info.causes_knockdown:
		knockdown_remaining = maxf(
			1.20,
			info.stun_time
		)
		stagger_remaining = 0.0
		was_knocked_down = true
	else:
		stagger_remaining = maxf(
			stagger_remaining,
			info.stun_time
		)

func tick(delta: float, visual: Node2D) -> void:
	knockback_velocity = knockback_velocity.move_toward(
		Vector2.ZERO,
		900.0 * delta
	)

	if knockdown_remaining > 0.0:
		knockdown_remaining = maxf(
			0.0,
			knockdown_remaining - delta
		)

		visual.rotation = 1.35
		visual.position = Vector2.ZERO
		return

	if was_knocked_down:
		visual.rotation = 0.0
		was_knocked_down = false

	if stagger_remaining > 0.0:
		stagger_remaining = maxf(
			0.0,
			stagger_remaining - delta
		)

		var strength: float = clampf(
			stagger_remaining / 0.85,
			0.0,
			1.0
		)

		visual.position = Vector2(
			0.0,
			sin(Time.get_ticks_msec() * 0.045)
			* 3.0
			* strength
		)
	else:
		visual.position = Vector2.ZERO

func owns_motion() -> bool:
	return (
		knockdown_remaining > 0.0
		or stagger_remaining > 0.0
	)

func can_act() -> bool:
	return not owns_motion()

func motion_velocity() -> Vector2:
	return knockback_velocity

func reset(visual: Node2D) -> void:
	knockback_velocity = Vector2.ZERO
	stagger_remaining = 0.0
	knockdown_remaining = 0.0
	was_knocked_down = false

	visual.position = Vector2.ZERO
	visual.rotation = 0.0