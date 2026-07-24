class_name EnemyStrike
extends RefCounted

var pattern: TestDummyAttackPattern = (
	TestDummyAttackPattern.new()
)

func perform(
	actor: CharacterBody2D,
	direction: Vector2,
	profile: EnemyAttackProfile
) -> bool:
	var target: Hurtbox = PlayerHurtboxQuery.find_first(
		actor,
		actor.global_position,
		direction,
		profile.attack_range,
		profile.attack_width
	)

	if target == null:
		return false

	var info: DamageInfo = pattern.next_hit(
		actor,
		direction
	)

	return target.receive_damage(info)