class_name EnemyMeleePositioning
extends RefCounted

func decide(
	actor: CharacterBody2D,
	target: Node2D,
	definition: EnemyDefinition,
	surround: EnemySurroundAgent,
	separation: EnemySeparation,
	motion: EnemyMotion,
	delta: float
) -> EnemyMoveDecision:
	var decision := EnemyMoveDecision.new()

	var offset: Vector2 = (
		target.global_position - actor.global_position
	)

	var distance: float = offset.length()
	var direction: Vector2 = offset.normalized()

	if (
		definition.retreat_distance > 0.0
		and distance < definition.retreat_distance
	):
		var retreat_goal: Vector2 = (
			actor.global_position - direction * 100.0
		)

		decision.velocity = motion.chase(
			actor.global_position,
			retreat_goal,
			definition,
			delta
		)

		return decision

	if (
		surround.can_attack()
		and distance <= definition.attack_start_distance
	):
		decision.should_attack = true
		return decision

	var base_goal: Vector2 = surround.goal_position(
		target.global_position
	)

	var radial: Vector2 = (
		base_goal - target.global_position
	).normalized()

	if radial == Vector2.ZERO:
		radial = (
			actor.global_position - target.global_position
		).normalized()

	var goal: Vector2 = (
		target.global_position
		+ radial * definition.preferred_distance
	)

	decision.velocity = motion.chase(
		actor.global_position,
		goal,
		definition,
		delta
	) + separation.steering(actor)

	return decision