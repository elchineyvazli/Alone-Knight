class_name BerserkTargeting
extends RefCounted

static func find_target(
	body: CharacterBody2D,
	facing: Vector2,
	maximum_distance: float,
	lane_width: float
) -> Hurtbox:
	return MeleeQuery.find_first(
		body,
		body.global_position,
		facing,
		maximum_distance,
		lane_width
	)

static func destination_for(
	body: CharacterBody2D,
	target: Hurtbox,
	facing: Vector2,
	maximum_distance: float,
	stop_distance: float
) -> Vector2:
	var direction: Vector2 = facing.normalized()

	if direction == Vector2.ZERO:
		direction = Vector2.RIGHT

	var travel_distance: float = maximum_distance

	if target != null and is_instance_valid(target):
		var target_position: Vector2 = target.global_position

		if target.actor != null and is_instance_valid(target.actor):
			target_position = target.actor.global_position

		var projected: float = (
			target_position - body.global_position
		).dot(direction)

		travel_distance = clampf(
			projected - stop_distance,
			0.0,
			maximum_distance
		)

	return body.global_position + direction * travel_distance