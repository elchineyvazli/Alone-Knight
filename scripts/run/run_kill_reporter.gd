class_name RunKillReporter
extends RefCounted


static func report(
	context: Node,
	info: DamageInfo,
	enemy_kind: int
) -> void:
	if context == null or info == null:
		return

	if not _was_killed_by_player(info.source):
		return

	var stats: Node = context.get_tree().get_first_node_in_group(
		"run_stats"
	)

	if stats == null:
		return

	stats.call(
		"record_kill",
		enemy_kind
	)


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
			return owner_node.is_in_group("player")

	return false