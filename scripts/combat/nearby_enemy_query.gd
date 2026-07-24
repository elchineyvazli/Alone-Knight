class_name NearbyEnemyQuery
extends RefCounted

const ENEMY_HURTBOX_MASK: int = 8

static func find_nearest(
	world_node: Node2D,
	origin: Vector2,
	radius: float,
	excluded_ids: Dictionary
) -> Hurtbox:
	var shape := CircleShape2D.new()
	shape.radius = radius

	var query := PhysicsShapeQueryParameters2D.new()
	query.shape = shape
	query.transform = Transform2D(0.0, origin)
	query.collision_mask = ENEMY_HURTBOX_MASK
	query.collide_with_areas = true
	query.collide_with_bodies = false

	var space := world_node.get_world_2d().direct_space_state
	var results: Array[Dictionary] = space.intersect_shape(
		query,
		32
	)

	var nearest: Hurtbox
	var nearest_distance: float = INF

	for result: Dictionary in results:
		var collider: Variant = result.get("collider")

		if not collider is Hurtbox:
			continue

		var hurtbox := collider as Hurtbox
		var hurtbox_id: int = hurtbox.get_instance_id()

		if excluded_ids.has(hurtbox_id):
			continue

		var target_position: Vector2 = hurtbox.global_position

		if (
			hurtbox.actor != null
			and is_instance_valid(hurtbox.actor)
		):
			target_position = hurtbox.actor.global_position

		var distance: float = origin.distance_to(
			target_position
		)

		if distance < nearest_distance:
			nearest = hurtbox
			nearest_distance = distance

	return nearest