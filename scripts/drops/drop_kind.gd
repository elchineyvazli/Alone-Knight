class_name DropKind
extends RefCounted

const HEALTH_POTION: int = 0
const BERSERK_SHARD: int = 1


static func display_name(kind: int) -> String:
	match kind:
		HEALTH_POTION:
			return "Health Potion"

		BERSERK_SHARD:
			return "Berserk Shard"

		_:
			return "Unknown Item"