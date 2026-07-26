class_name EnemyXpReward
extends RefCounted


static func grant(
	context: Node,
	info: DamageInfo,
	enemy_kind: int
) -> void:
	if context == null or info == null:
		return

	if not _was_killed_by_player(info.source):
		return

	var progression: Node = (
		context.get_tree()
		.get_first_node_in_group(
			"player_progression"
		)
	)

	if progression == null:
		return

	progression.call(
		"add_xp",
		_reward_for(enemy_kind)
	)


static func _reward_for(enemy_kind: int) -> int:
	match enemy_kind:
		EnemyKind.SPEARMAN:
			return 16

		EnemyKind.ARCHER:
			return 18

		EnemyKind.HEAVY:
			return 32

		EnemyKind.CAPTAIN:
			return 100

		_:
			return 12


static func _was_killed_by_player(source: Node) -> bool:
	if source == null or not is_instance_valid(source):
		return false

	if source.is_in_group("player"):
		return true

	if source.has_method("kill_owner"):
		var owner_value: Variant = source.call(
			"kill_owner"
		)

		if owner_value is Node:
			var owner_node: Node = owner_value as Node

			return owner_node.is_in_group(
				"player"
			)

	return false