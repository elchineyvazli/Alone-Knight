class_name EnemyAI
extends Node

var actor: CharacterBody2D
var visual: Node2D
var definition: EnemyDefinition

var surround: EnemySurroundAgent
var separation: EnemySeparation

var targeting := EnemyTargeting.new()
var motion := EnemyMotion.new()
var phase := EnemyAttackPhase.new()
var attack_cycle := EnemyAttackCycle.new()

var melee_positioning := EnemyMeleePositioning.new()
var ranged_positioning := EnemyRangedPositioning.new()

func configure(
	owner_actor: CharacterBody2D,
	visual_node: Node2D,
	enemy_definition: EnemyDefinition,
	surround_agent: EnemySurroundAgent,
	separation_system: EnemySeparation
) -> void:
	actor = owner_actor
	visual = visual_node
	definition = enemy_definition
	surround = surround_agent
	separation = separation_system

	attack_cycle.configure(definition)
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
	motion.reset()
	attack_cycle.reset()

	if visual != null:
		visual.call("set_attack_progress", -1.0)

func maximum_move_speed() -> float:
	return definition.move_speed

func _tick_wait(
	target: Node2D,
	delta: float
) -> Vector2:
	_face_target(target)
	visual.call("set_attack_progress", -1.0)

	if phase.wait_finished():
		phase.enter(EnemyAttackState.APPROACH)

	return motion.brake(definition, delta)

func _tick_approach(
	target: Node2D,
	delta: float
) -> Vector2:
	_face_target(target)

	var decision: EnemyMoveDecision

	if definition.ranged:
		decision = ranged_positioning.decide(
			actor,
			target,
			definition,
			separation,
			motion,
			delta
		)
	else:
		decision = melee_positioning.decide(
			actor,
			target,
			definition,
			surround,
			separation,
			motion,
			delta
		)

	if decision.should_attack:
		motion.reset()

		attack_cycle.begin(
			targeting.direction_from(actor.global_position),
			phase
		)

		return Vector2.ZERO

	return decision.velocity

func _tick_windup(target: Node2D) -> Vector2:
	if attack_cycle.update_windup(
		actor,
		target,
		visual,
		phase
	):
		phase.enter(EnemyAttackState.RECOVERY)

	return Vector2.ZERO

func _tick_recovery() -> Vector2:
	if attack_cycle.update_recovery(visual, phase):
		phase.begin_wait(definition.reengage_delay)

	return Vector2.ZERO

func _idle_velocity(delta: float) -> Vector2:
	return motion.brake(definition, delta)

func _face_target(target: Node2D) -> void:
	var direction: Vector2 = (
		target.global_position - actor.global_position
	)

	if direction != Vector2.ZERO:
		visual.rotation = direction.angle()

func _actor_can_attack() -> bool:
	return bool(actor.call("can_attack"))