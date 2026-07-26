class_name EnemyLineOfSight
extends RefCounted

const HURTBOX_MASK: int = 8 | 16

static func has_clear_shot(
	shooter: CharacterBody2D,
	target: Node2D
) -> bool:
	var direction: Vector2 = (
		target.global_position - shooter.global_position
	).normalized()

	var origin: Vector2 = (
		shooter.global_position + direction * 32.0
	)

	var query := PhysicsRayQueryParameters2D.create(
		origin,
		target.global_position,
		HURTBOX_MASK
	)

	query.collide_with_areas = true
	query.collide_with_bodies = false

	var shooter_hurtbox := shooter.get_node_or_null(
		"Hurtbox"
	) as Area2D

	if shooter_hurtbox != null:
		var excluded: Array[RID] = [
			shooter_hurtbox.get_rid()
		]
		query.exclude = excluded

	var result: Dictionary = (
		shooter.get_world_2d()
		.direct_space_state
		.intersect_ray(query)
	)

	if result.is_empty():
		return false

	var collider: Variant = result.get("collider")

	if not collider is Hurtbox:
		return false

	var hurtbox := collider as Hurtbox
	return hurtbox.actor == target