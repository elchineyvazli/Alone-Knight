class_name PlayerState
extends RefCounted

const IDLE: int = 0
const RUN: int = 1
const ATTACK: int = 2
const GUARD: int = 3
const BERSERK_WINDUP: int = 4
const BERSERK_DASH: int = 5
const BERSERK_STRIKE: int = 6
const HURT: int = 7
const KNOCKED_DOWN: int = 8
const DEAD: int = 9
const SHIELD_BASH: int = 10

static func debug_name(state: int) -> String:
	match state:
		IDLE:
			return "IDLE"
		RUN:
			return "RUN"
		ATTACK:
			return "ATTACK"
		GUARD:
			return "GUARD"
		BERSERK_WINDUP:
			return "BERSERK WINDUP"
		BERSERK_DASH:
			return "BERSERK DASH"
		BERSERK_STRIKE:
			return "BERSERK STRIKE"
		HURT:
			return "HURT"
		KNOCKED_DOWN:
			return "KNOCKED DOWN"
		DEAD:
			return "DEAD"
		SHIELD_BASH:
			return "SHIELD BASH"
		_:
			return "UNKNOWN"

static func visual_name(state: int) -> StringName:
	match state:
		ATTACK:
			return &"attack"
		SHIELD_BASH:
			return &"shield_bash"
		BERSERK_WINDUP:
			return &"berserk_windup"
		BERSERK_DASH:
			return &"berserk_dash"
		BERSERK_STRIKE:
			return &"berserk_strike"
		_:
			return &"free"
