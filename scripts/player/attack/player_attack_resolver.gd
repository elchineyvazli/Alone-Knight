class_name PlayerAttackResolver
extends RefCounted

func hit_many(
	body: CharacterBody2D,
	targets: Array[Hurtbox],
	damage: float,
	direction: Vector2,
	knockback: float,
	stun_time: float,
	blood_strength: float
) -> Dictionary:
	var hit_ids: Dictionary = {}

	for target: Hurtbox in targets:
		if target == null or not is_instance_valid(target):
			continue

		hit_ids[target.get_instance_id()] = true

		hit_one(
			body,
			target,
			damage,
			direction,
			knockback,
			stun_time,
			blood_strength
		)

	return hit_ids

func hit_one(
	body: CharacterBody2D,
	target: Hurtbox,
	damage: float,
	direction: Vector2,
	knockback: float,
	stun_time: float,
	blood_strength: float
) -> bool:
	if target == null or not is_instance_valid(target):
		return false

	var hit_direction: Vector2 = direction.normalized()
	var target_position: Vector2 = target.global_position

	if (
		target.actor != null
		and is_instance_valid(target.actor)
	):
		target_position = target.actor.global_position

		var toward_target: Vector2 = (
			target_position - body.global_position
		)

		if toward_target != Vector2.ZERO:
			hit_direction = toward_target.normalized()

	var info := DamageInfo.new(
		damage,
		hit_direction,
		knockback,
		false,
		body,
		stun_time
	)

	var applied: bool = target.receive_damage(info)

	if applied and blood_strength > 0.0:
		BloodSpawner.spawn_hit(
			body,
			target_position,
			hit_direction,
			blood_strength
		)

	return applied