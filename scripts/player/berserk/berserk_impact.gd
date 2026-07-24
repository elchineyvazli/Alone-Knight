class_name BerserkImpact
extends RefCounted

func perform(
	body: CharacterBody2D,
	facing: Vector2,
	stats: PlayerStats
) -> void:
	var direction: Vector2 = facing.normalized()

	if direction == Vector2.ZERO:
		direction = Vector2.RIGHT

	var hard_targets: Array[Hurtbox] = MeleeQuery.find_all(
		body,
		body.global_position,
		direction,
		stats.berserk_hard_range,
		stats.berserk_hard_width
	)

	var hard_ids: Dictionary = {}

	for target: Hurtbox in hard_targets:
		if target == null or not is_instance_valid(target):
			continue

		hard_ids[target.get_instance_id()] = true

		var hard_hit: DamageInfo = DamageInfo.new(
			stats.berserk_damage(),
			direction,
			stats.berserk_knockback,
			true,
			body,
			stats.berserk_hard_stun
		)

		target.receive_damage(hard_hit)

	var shock_targets: Array[Hurtbox] = MeleeQuery.find_all(
		body,
		body.global_position,
		direction,
		stats.berserk_shock_range,
		stats.berserk_shock_width
	)

	for target: Hurtbox in shock_targets:
		if target == null or not is_instance_valid(target):
			continue

		if hard_ids.has(target.get_instance_id()):
			continue

		var shock_hit: DamageInfo = DamageInfo.new(
			0.0,
			direction,
			stats.berserk_shock_knockback,
			false,
			body,
			stats.berserk_shock_stun
		)

		target.receive_damage(shock_hit)