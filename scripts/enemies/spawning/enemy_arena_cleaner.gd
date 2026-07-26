class_name EnemyArenaCleaner
extends RefCounted

const ARROW_SCRIPT_PATH := (
	"res://scripts/enemies/projectiles/enemy_arrow.gd"
)


static func clear(
	tree: SceneTree,
	spawn_parent: Node
) -> void:
	if tree == null:
		return

	_clear_group(tree, &"enemy")
	_clear_group(tree, &"world_drop")

	if (
		spawn_parent != null
		and is_instance_valid(spawn_parent)
	):
		_clear_projectiles(spawn_parent)


static func _clear_group(
	tree: SceneTree,
	group_name: StringName
) -> void:
	for node: Node in tree.get_nodes_in_group(
		String(group_name)
	):
		if is_instance_valid(node):
			node.queue_free()


static func _clear_projectiles(node: Node) -> void:
	if node == null or not is_instance_valid(node):
		return

	for child: Node in node.get_children():
		var script := child.get_script() as Script

		if (
			script != null
			and script.resource_path == ARROW_SCRIPT_PATH
		):
			child.queue_free()
			continue

		_clear_projectiles(child)