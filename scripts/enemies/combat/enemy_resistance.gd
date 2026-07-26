class_name EnemyResistance
extends RefCounted

static func resolve(
	info: DamageInfo,
	definition: EnemyDefinition
) -> DamageInfo:
	var knockdown: bool = info.causes_knockdown

	if (
		knockdown
		and definition.knockdown_threshold > 0.0
		and info.knockback < definition.knockdown_threshold
	):
		knockdown = false

	return DamageInfo.new(
		info.amount * definition.damage_taken_multiplier,
		info.direction,
		info.knockback * definition.knockback_multiplier,
		knockdown,
		info.source,
		info.stun_time * definition.stun_multiplier
	)