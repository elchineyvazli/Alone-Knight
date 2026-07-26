class_name EnemyDropSpawner
extends RefCounted

const DROP_SCENE: PackedScene = preload(
	"res://scenes/drops/world_drop.tscn"
)

const MAXIMUM_DROPS: int = 32


static func spawn_for_enemy(
	context: Node,
	enemy_kind: int,
	death_position: Vector2
) -> void:
	var scene: Node = context.get_tree().current_scene

	if scene == null:
		return

	var rewards: Array[DropReward] = (
		EnemyDropTable.roll(enemy_kind)
	)

	for reward: DropReward in rewards:
		_trim_old_drops(context)

		var drop := DROP_SCENE.instantiate() as WorldDrop

		drop.configure(
			reward.kind,
			reward.amount
		)

		drop.global_position = (
			death_position
			+ Vector2.from_angle(
				randf_range(0.0, TAU)
			) * randf_range(8.0, 24.0)
		)

		scene.add_child(drop)


static func _trim_old_drops(context: Node) -> void:
	var drops: Array[Node] = (
		context.get_tree().get_nodes_in_group(
			"world_drop"
		)
	)

	if drops.size() < MAXIMUM_DROPS:
		return

	var oldest: Node = drops[0]

	if oldest != null and is_instance_valid(oldest):
		oldest.queue_free()