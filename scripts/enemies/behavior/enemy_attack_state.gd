class_name EnemyAttackState
extends RefCounted

const WAIT: int = 0
const APPROACH: int = 1
const WINDUP: int = 2
const RECOVERY: int = 3

static func debug_name(state: int) -> String:
	match state:
		WAIT:
			return "WAIT"
		APPROACH:
			return "APPROACH"
		WINDUP:
			return "WINDUP"
		RECOVERY:
			return "RECOVERY"
		_:
			return "UNKNOWN"