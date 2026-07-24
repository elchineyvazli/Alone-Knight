class_name TestDummyAttack
extends Node

var actor: CharacterBody2D
var visual: Node2D
var surround: EnemySurroundAgent
var separation: EnemySeparation

var profile: EnemyAttackProfile = EnemyAttackProfile.new()
var phase: EnemyAttackPhase = EnemyAttackPhase.new()
var targeting: EnemyTargeting = EnemyTargeting.new()
var approach: EnemyApproach = EnemyApproach.new()
var strike: EnemyStrike = EnemyStrike.new()
var sequence: EnemyAttackSequence = EnemyAttackSequence.new()

func configure(
	owner_actor: CharacterBody2D,
	visual_node: Node2D,
	surround_agent: EnemySurroundAgent,
	separation_system: EnemySeparation
) -> void:
	actor = owner_actor
	visual = visual_node
	surround = surround_agent
	separation = separation_system

	phase.begin_wait(randf_range(0.15, 0.65))

func tick(delta: float) -> Vector2:
	phase.tick(delta)
	surround.tick(delta)

	var target: Node2D = targeting.refresh(get_tree())

	if target == null or not _actor_can_attack():
		return _idle_velocity(delta)

	match phase.state:
		EnemyAttackState.WAIT:
			return _tick_wait(target, delta)

		EnemyAttackState.APPROACH:
			return _tick_approach(target, delta)

		EnemyAttackState.WINDUP:
			return _tick_windup(target)

		EnemyAttackState.RECOVERY:
			return _tick_recovery()

	return Vector2.ZERO

func cancel(wait_time: float = 0.25) -> void:
	phase.begin_wait(wait_time)
	approach.reset()
	sequence.reset()

	if visual != null:
		visual.call("set_attack_progress", -1.0)

func maximum_move_speed() -> float:
	return profile.move_speed

func _tick_wait(target: Node2D, delta: float) -> Vector2:
	_face_target(target)

	if phase.wait_finished():
		phase.enter(EnemyAttackState.APPROACH)

	return approach.brake(profile, delta)

func _tick_approach(
	target: Node2D,
	delta: float
) -> Vector2:
	_face_target(target)

	var player_distance: float = actor.global_position.distance_to(
		target.global_position
	)

	if (
		surround.can_attack()
		and player_distance <= profile.attack_start_distance
	):
		approach.reset()
		sequence.begin(
			targeting.direction_from(actor.global_position),
			phase
		)
		return Vector2.ZERO

	var goal: Vector2 = surround.goal_position(
		target.global_position
	)

	return approach.chase(
		actor.global_position,
		goal,
		profile,
		delta
	) + separation.steering(actor)

func _tick_windup(target: Node2D) -> Vector2:
	if sequence.update_windup(
		actor,
		target,
		visual,
		phase,
		profile,
		strike
	):
		phase.enter(EnemyAttackState.RECOVERY)

	return Vector2.ZERO

func _tick_recovery() -> Vector2:
	if sequence.update_recovery(visual, phase, profile):
		phase.begin_wait(profile.reengage_delay)

	return Vector2.ZERO

func _idle_velocity(delta: float) -> Vector2:
	return approach.brake(profile, delta)

func _face_target(target: Node2D) -> void:
	var direction: Vector2 = (
		target.global_position - actor.global_position
	)

	if direction != Vector2.ZERO:
		visual.rotation = direction.angle()

func _actor_can_attack() -> bool:
	return bool(actor.call("can_attack"))