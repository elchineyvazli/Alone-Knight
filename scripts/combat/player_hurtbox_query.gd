class_name PlayerHurtboxQuery
extends RefCounted

const PLAYER_HURTBOX_MASK: int = 16

static func find_first(
	world_node: Node2D,
	origin: Vector2,
	direction: Vector2,
	reach: float,
	width: float
) -> Hurtbox:
	var facing: Vector2 = direction.normalized()

	if facing == Vector2.ZERO:
		return null

	var shape: RectangleShape2D = RectangleShape2D.new()
	shape.size = Vector2(reach, width)

	var query: PhysicsShapeQueryParameters2D = (
		PhysicsShapeQueryParameters2D.new()
	)

	query.shape = shape
	query.transform = Transform2D(
		facing.angle(),
		origin + facing * reach * 0.5
	)
	query.collision_mask = PLAYER_HURTBOX_MASK
	query.collide_with_areas = true
	query.collide_with_bodies = false

	var space: PhysicsDirectSpaceState2D = (
		world_node.get_world_2d().direct_space_state
	)

	var results: Array[Dictionary] = space.intersect_shape(
		query,
		8
	)

	var nearest: Hurtbox = null
	var nearest_distance: float = INF

	for result: Dictionary in results:
		var collider_value: Variant = result.get("collider")

		if not collider_value is Hurtbox:
			continue

		var candidate: Hurtbox = collider_value as Hurtbox
		var offset: Vector2 = candidate.global_position - origin
		var distance: float = offset.dot(facing)

		if distance >= 0.0 and distance < nearest_distance:
			nearest = candidate
			nearest_distance = distance

	return nearest