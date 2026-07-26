class_name EnemyRangedPositioning
extends RefCounted

var strafe_sign: float = 1.0
var strafe_timer: float = 0.0

func decide(
	actor: CharacterBody2D,
	target: Node2D,
	definition: EnemyDefinition,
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

	var clear_shot: bool = (
		EnemyLineOfSight.has_clear_shot(actor, target)
	)

	if (
		distance <= definition.attack_start_distance
		and distance >= definition.retreat_distance
		and clear_shot
	):
		decision.should_attack = true
		return decision

	var goal: Vector2

	if distance < definition.retreat_distance:
		goal = actor.global_position - direction * 125.0

	elif distance > definition.preferred_distance + 55.0:
		goal = (
			target.global_position
			- direction * definition.preferred_distance
		)

	else:
		_update_strafe(delta)

		goal = (
			actor.global_position
			+ direction.orthogonal()
			* strafe_sign
			* 125.0
		)

	decision.velocity = motion.chase(
		actor.global_position,
		goal,
		definition,
		delta
	) + separation.steering(actor)

	return decision

func _update_strafe(delta: float) -> void:
	strafe_timer -= delta

	if strafe_timer > 0.0:
		return

	strafe_timer = randf_range(1.2, 2.4)
	strafe_sign *= -1.0