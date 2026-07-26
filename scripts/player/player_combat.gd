class_name PlayerCombat
extends Node

var machine := PlayerStateMachine.new()
var stats := PlayerStats.new()
var locked_direction := Vector2.RIGHT
var berserk_motion := BerserkMotion.new()
var berserk_meter: BerserkMeter

var guard_selector := GuardActionSelector.new()
var guard_choice: int = -1

func configure(
	shared_stats: PlayerStats,
	shared_meter: BerserkMeter
) -> void:
	stats = shared_stats
	berserk_meter = shared_meter

func read_input(
	body: CharacterBody2D,
	facing: Vector2,
	moving: bool
) -> void:
	if not Input.is_action_pressed("guard"):
		guard_choice = -1

	if not PlayerStateRules.accepts_player_input(
		machine.current
	):
		return

	if Input.is_action_just_pressed("berserk"):
		if (
			berserk_meter != null
			and berserk_meter.try_consume()
		):
			locked_direction = facing.normalized()
	
			berserk_motion.begin(
				body,
				locked_direction,
				stats
			)
	
			machine.restart(
				PlayerState.BERSERK_WINDUP
			)
	
			return

	if Input.is_action_just_pressed("attack"):
		machine.restart(PlayerState.ATTACK)
		return

	if Input.is_action_just_pressed("guard"):
		guard_choice = guard_selector.choose(
			stats.shield_bash_chance
		)

		if guard_choice == GuardActionSelector.SHIELD_BASH:
			machine.restart(PlayerState.SHIELD_BASH)
		else:
			machine.change(PlayerState.GUARD)

		return

	if (
		Input.is_action_pressed("guard")
		and guard_choice == GuardActionSelector.HOLD_GUARD
	):
		machine.change(PlayerState.GUARD)
		return

	machine.change(
		PlayerState.RUN if moving else PlayerState.IDLE
	)

func tick(delta: float) -> void:
	machine.tick(delta)

	match machine.current:
		PlayerState.ATTACK:
			if machine.elapsed >= stats.attack_time:
				machine.change(PlayerState.IDLE)

		PlayerState.SHIELD_BASH:
			if machine.elapsed >= stats.shield_bash_time:
				machine.change(PlayerState.IDLE)

		PlayerState.BERSERK_WINDUP:
			if machine.elapsed >= stats.berserk_windup_time:
				machine.change(PlayerState.BERSERK_DASH)

		PlayerState.BERSERK_DASH:
			if machine.elapsed >= stats.berserk_dash_time:
				machine.change(PlayerState.BERSERK_STRIKE)

		PlayerState.BERSERK_STRIKE:
			if machine.elapsed >= stats.berserk_strike_time:
				machine.change(PlayerState.IDLE)

func apply_special_motion(
	body: CharacterBody2D,
	delta: float
) -> void:
	if machine.current == PlayerState.BERSERK_DASH:
		berserk_motion.step(body, delta)
	else:
		berserk_motion.stop(body)

func force_state(next_state: int) -> void:
	machine.restart(next_state)

func current_state() -> int:
	return machine.current

func is_berserking() -> bool:
	return (
		machine.current == PlayerState.BERSERK_WINDUP
		or machine.current == PlayerState.BERSERK_DASH
		or machine.current == PlayerState.BERSERK_STRIKE
	)

func owns_motion() -> bool:
	return PlayerStateRules.owns_character_motion(
		machine.current
	)

func is_direction_locked() -> bool:
	return PlayerStateRules.locks_facing_direction(
		machine.current
	)

func speed_multiplier() -> float:
	return PlayerStateRules.movement_multiplier(
		machine.current,
		stats
	)

func visual_state() -> StringName:
	return PlayerState.visual_name(machine.current)

func current_state_name() -> String:
	return PlayerState.debug_name(machine.current)

func state_progress() -> float:
	var duration: float = _current_duration()

	if duration <= 0.0:
		return 0.0

	return machine.progress(duration)

func is_guarding() -> bool:
	return PlayerStateRules.is_guarding(machine.current)

func berserk_target() -> Hurtbox:
	return berserk_motion.target

func _current_duration() -> float:
	match machine.current:
		PlayerState.ATTACK:
			return stats.attack_time
		PlayerState.SHIELD_BASH:
			return stats.shield_bash_time
		PlayerState.BERSERK_WINDUP:
			return stats.berserk_windup_time
		PlayerState.BERSERK_DASH:
			return stats.berserk_dash_time
		PlayerState.BERSERK_STRIKE:
			return stats.berserk_strike_time
		_:
			return 0.0
