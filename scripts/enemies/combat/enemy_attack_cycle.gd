class_name EnemyAttackCycle
extends RefCounted

var definition: EnemyDefinition

var locked_direction: Vector2 = Vector2.LEFT
var committed: bool = false
var hit_done: bool = false

var melee := EnemyMeleeStrike.new()
var ranged := EnemyRangedStrike.new()

func configure(enemy_definition: EnemyDefinition) -> void:
	definition = enemy_definition

	melee.configure(definition)
	ranged.configure(definition)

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
	phase: EnemyAttackPhase
) -> bool:
	var progress: float = phase.progress(
		definition.windup_time
	)

	if not committed:
		var tracking: Vector2 = (
			target.global_position - actor.global_position
		)

		if tracking != Vector2.ZERO:
			locked_direction = tracking.normalized()

		if progress >= definition.commit_progress:
			committed = true

	visual.rotation = locked_direction.angle()
	visual.call("set_attack_progress", progress)

	if not hit_done and progress >= definition.hit_progress:
		hit_done = true
		_perform_strike(actor)

	return progress >= 1.0

func update_recovery(
	visual: Node2D,
	phase: EnemyAttackPhase
) -> bool:
	var progress: float = phase.progress(
		definition.recovery_time
	)

	visual.call(
		"set_attack_progress",
		1.0 + progress
	)

	return progress >= 1.0

func reset() -> void:
	committed = false
	hit_done = false

func _perform_strike(actor: CharacterBody2D) -> void:
	if definition.ranged:
		ranged.perform(actor, locked_direction, definition)
	else:
		melee.perform(actor, locked_direction, definition)