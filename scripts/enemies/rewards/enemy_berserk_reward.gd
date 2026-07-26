class_name EnemyBerserkReward
extends RefCounted


static func grant(
	definition,
	info: DamageInfo
) -> void:
	if definition == null or info == null:
		return

	var killer: Node = _resolve_killer(info.source)

	if killer == null:
		return

	if not killer.has_method("add_berserk_energy"):
		return

	killer.call(
		"add_berserk_energy",
		_reward_for_kind(int(definition.kind))
	)


static func _reward_for_kind(kind: int) -> float:
	match kind:
		EnemyKind.SPEARMAN:
			return 12.0

		EnemyKind.ARCHER:
			return 14.0

		EnemyKind.HEAVY:
			return 24.0

		EnemyKind.CAPTAIN:
			return 45.0

		_:
			return 10.0


static func _resolve_killer(source: Node) -> Node:
	if source == null or not is_instance_valid(source):
		return null

	if source.is_in_group("player"):
		return source

	if source.has_method("kill_owner"):
		var owner_value: Variant = source.call("kill_owner")

		if owner_value is Node:
			var owner_node: Node = owner_value as Node

			if owner_node.is_in_group("player"):
				return owner_node

	return null