class_name EnemyMeleeStrike
extends RefCounted

var pattern := EnemyDamagePattern.new()

func configure(definition: EnemyDefinition) -> void:
	pattern.configure(definition)

func perform(
	actor: CharacterBody2D,
	direction: Vector2,
	definition: EnemyDefinition
) -> bool:
	var target: Hurtbox = PlayerHurtboxQuery.find_first(
		actor,
		actor.global_position,
		direction,
		definition.attack_range,
		definition.attack_width
	)

	if target == null:
		return false

	var info: DamageInfo = pattern.next_hit(
		actor,
		direction
	)

	return target.receive_damage(info)