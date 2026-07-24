class_name EnemyTargeting
extends RefCounted

var target: Node2D

func refresh(tree: SceneTree) -> Node2D:
	if not _is_usable(target):
		target = tree.get_first_node_in_group(
			"player"
		) as Node2D

	if not _is_usable(target):
		return null

	return target

func direction_from(origin: Vector2) -> Vector2:
	if not _is_usable(target):
		return Vector2.ZERO

	return (
		target.global_position - origin
	).normalized()

func distance_from(origin: Vector2) -> float:
	if not _is_usable(target):
		return INF

	return origin.distance_to(target.global_position)

func _is_usable(candidate: Node2D) -> bool:
	if candidate == null or not is_instance_valid(candidate):
		return false

	if candidate.has_method("current_health"):
		var health_value: float = float(
			candidate.call("current_health")
		)
		return health_value > 0.0

	return candidate.visible