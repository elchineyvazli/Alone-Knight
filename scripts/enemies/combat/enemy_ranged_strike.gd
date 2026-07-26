class_name EnemyRangedStrike
extends RefCounted

var pattern := EnemyDamagePattern.new()

func configure(definition: EnemyDefinition) -> void:
	pattern.configure(definition)

func perform(
	actor: CharacterBody2D,
	direction: Vector2,
	definition: EnemyDefinition
) -> bool:
	var info: DamageInfo = pattern.next_hit(
		actor,
		direction
	)

	var arrow := EnemyArrow.new()
	arrow.name = "EnemyArrow"

	actor.get_tree().current_scene.add_child(arrow)

	arrow.global_position = (
		actor.global_position
		+ direction.normalized() * 34.0
	)

	arrow.configure(
		actor,
		direction,
		definition.projectile_speed,
		info
	)

	return true