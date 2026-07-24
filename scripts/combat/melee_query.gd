class_name MeleeQuery
extends RefCounted

const ENEMY_HURTBOX_MASK: int = 8

static func find_all(
	world_node: Node2D,
	origin: Vector2,
	direction: Vector2,
	reach: float,
	width: float
) -> Array[Hurtbox]:
	var facing: Vector2 = direction.normalized()
	if facing == Vector2.ZERO:
		facing = Vector2.RIGHT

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
	query.collision_mask = ENEMY_HURTBOX_MASK
	query.collide_with_areas = true
	query.collide_with_bodies = false

	var space: PhysicsDirectSpaceState2D = (
		world_node.get_world_2d().direct_space_state
	)
	var results: Array[Dictionary] = space.intersect_shape(query, 32)
	var hurtboxes: Array[Hurtbox] = []

	for result: Dictionary in results:
		var collider_value: Variant = result.get("collider")

		if collider_value is Hurtbox:
			var hurtbox: Hurtbox = collider_value as Hurtbox

			if not hurtboxes.has(hurtbox):
				hurtboxes.append(hurtbox)

	return hurtboxes

static func find_first(
	world_node: Node2D,
	origin: Vector2,
	direction: Vector2,
	reach: float,
	width: float
) -> Hurtbox:
	var facing: Vector2 = direction.normalized()
	if facing == Vector2.ZERO:
		facing = Vector2.RIGHT

	var nearest: Hurtbox = null
	var nearest_distance: float = INF

	for hurtbox: Hurtbox in find_all(
		world_node,
		origin,
		facing,
		reach,
		width
	):
		var offset: Vector2 = hurtbox.global_position - origin
		var forward_distance: float = offset.dot(facing)

		if (
			forward_distance >= 0.0
			and forward_distance < nearest_distance
		):
			nearest = hurtbox
			nearest_distance = forward_distance

	return nearest
	