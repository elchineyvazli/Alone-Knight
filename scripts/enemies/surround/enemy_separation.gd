class_name EnemySeparation
extends RefCounted

var radius: float = 44.0
var strength: float = 135.0
var maximum_neighbors: int = 12

func steering(actor: CharacterBody2D) -> Vector2:
	var force: Vector2 = Vector2.ZERO
	var neighbor_count: int = 0

	for candidate: Node in actor.get_tree().get_nodes_in_group(
		"enemy"
	):
		if candidate == actor or not candidate is Node2D:
			continue

		var other: Node2D = candidate as Node2D

		if not other.visible:
			continue

		var offset: Vector2 = (
			actor.global_position - other.global_position
		)
		var distance: float = offset.length()

		if distance <= 0.01 or distance >= radius:
			continue

		var weight: float = 1.0 - distance / radius
		force += offset.normalized() * strength * weight

		neighbor_count += 1

		if neighbor_count >= maximum_neighbors:
			break

	return force.limit_length(strength)