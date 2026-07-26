class_name EnemyKind
extends RefCounted

const SWORDSMAN: int = 0
const SPEARMAN: int = 1
const ARCHER: int = 2
const HEAVY: int = 3
const CAPTAIN: int = 4

static func display_name(kind: int) -> String:
	match kind:
		SWORDSMAN:
			return "Swordsman"
		SPEARMAN:
			return "Spearman"
		ARCHER:
			return "Archer"
		HEAVY:
			return "Heavy Soldier"
		CAPTAIN:
			return "Captain"
		_:
			return "Enemy"