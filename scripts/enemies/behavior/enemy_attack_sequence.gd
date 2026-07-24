class_name EnemyAttackSequence
extends RefCounted

var locked_direction: Vector2 = Vector2.LEFT
var committed: bool = false
var hit_done: bool = false

func begin(
	direction: Vector2,
	phase: EnemyAttackPhase
) -> void:
	locked_direction = direction.normalized()

	if locked_direction == Vector2.ZERO:
		locked_direction = Vector2.LEFT

	committed = false
	hit_done = false
	phase.enter(EnemyAttackState.WINDUP)

func update_windup(
	actor: CharacterBody2D,
	target: Node2D,
	visual: Node2D,
	phase: EnemyAttackPhase,
	profile: EnemyAttackProfile,
	strike: EnemyStrike
) -> bool:
	var progress: float = phase.progress(
		profile.windup_time
	)

	if not committed:
		var tracking: Vector2 = (
			target.global_position - actor.global_position
		)

		if tracking != Vector2.ZERO:
			locked_direction = tracking.normalized()

		if progress >= profile.commit_progress:
			committed = true

	visual.rotation = locked_direction.angle()
	visual.call("set_attack_progress", progress)

	if not hit_done and progress >= profile.hit_progress:
		hit_done = true
		strike.perform(actor, locked_direction, profile)

	return progress >= 1.0

func update_recovery(
	visual: Node2D,
	phase: EnemyAttackPhase,
	profile: EnemyAttackProfile
) -> bool:
	var progress: float = phase.progress(
		profile.recovery_time
	)

	visual.call(
		"set_attack_progress",
		1.0 + progress
	)

	return progress >= 1.0

func reset() -> void:
	committed = false
	hit_done = false