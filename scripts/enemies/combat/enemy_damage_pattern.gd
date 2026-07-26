class_name EnemyDamagePattern
extends RefCounted

var definition: EnemyDefinition
var connected_hits: int = 0

func configure(enemy_definition: EnemyDefinition) -> void:
	definition = enemy_definition

func next_hit(
	attacker: Node,
	direction: Vector2
) -> DamageInfo:
	connected_hits += 1

	var heavy: bool = (
		definition.heavy_every > 0
		and connected_hits % definition.heavy_every == 0
	)

	if heavy:
		return DamageInfo.new(
			definition.heavy_damage,
			direction,
			definition.heavy_knockback,
			true,
			attacker,
			definition.heavy_stun
		)

	return DamageInfo.new(
		definition.normal_damage,
		direction,
		definition.normal_knockback,
		false,
		attacker,
		definition.normal_stun
	)