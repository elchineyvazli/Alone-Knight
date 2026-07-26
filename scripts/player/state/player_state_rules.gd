class_name PlayerStateRules
extends RefCounted

static func accepts_player_input(state: int) -> bool:
	return (
		state == PlayerState.IDLE
		or state == PlayerState.RUN
		or state == PlayerState.GUARD
	)

static func owns_character_motion(state: int) -> bool:
	return (
		state == PlayerState.BERSERK_WINDUP
		or state == PlayerState.BERSERK_DASH
		or state == PlayerState.BERSERK_STRIKE
	)

static func locks_facing_direction(state: int) -> bool:
	return (
		state == PlayerState.ATTACK
		or state == PlayerState.SHIELD_BASH
		or state == PlayerState.HURT
		or state == PlayerState.KNOCKED_DOWN
		or state == PlayerState.DEAD
		or owns_character_motion(state)
	)

static func is_guarding(state: int) -> bool:
	return state == PlayerState.GUARD

static func movement_multiplier(
	state: int,
	stats: PlayerStats
) -> float:
	match state:
		PlayerState.ATTACK:
			return stats.attack_move_multiplier

		PlayerState.GUARD:
			return stats.guard_move_multiplier

		PlayerState.SHIELD_BASH:
			return 0.0

		PlayerState.HURT:
			return 0.0

		PlayerState.KNOCKED_DOWN:
			return 0.0

		PlayerState.DEAD:
			return 0.0

		_:
			return 1.0
