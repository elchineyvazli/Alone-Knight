class_name EnemySpawnCycle
extends RefCounted

var enemy_scene: PackedScene
var spawn_parent: Node2D
var spawn_half_size: Vector2
var maximum_alive: int

var edges := EnemySpawnEdges.new()
var table := EnemySpawnTable.new()


func configure(
	scene: PackedScene,
	parent: Node2D,
	half_size: Vector2,
	max_alive: int
) -> void:
	enemy_scene = scene
	spawn_parent = parent
	spawn_half_size = half_size
	maximum_alive = max_alive


func runtime_is_valid() -> bool:
	return (
		enemy_scene != null
		and spawn_parent != null
		and is_instance_valid(spawn_parent)
		and spawn_parent.is_inside_tree()
	)


func spawn_batch(
	tree: SceneTree,
	elapsed: float,
	next_captain_time: float
) -> float:
	if tree == null or not runtime_is_valid():
		return next_captain_time

	var alive: int = tree.get_nodes_in_group(
		"enemy"
	).size()

	var available: int = maximum_alive - alive

	if available <= 0:
		return next_captain_time

	if (
		elapsed >= next_captain_time
		and not _captain_alive(tree)
	):
		_spawn_one(EnemyKind.CAPTAIN)
		next_captain_time += 90.0
		available -= 1

	var amount: int = mini(
		_batch_size(elapsed),
		available
	)

	for _index: int in range(maxi(amount, 0)):
		_spawn_one(
			table.choose(elapsed)
		)

	return next_captain_time


func current_interval(elapsed: float) -> float:
	var difficulty: float = clampf(
		elapsed / 150.0,
		0.0,
		1.0
	)

	return lerpf(
		0.72,
		0.22,
		difficulty
	)


func _spawn_one(kind: int) -> void:
	if not runtime_is_valid():
		return

	var enemy := (
		enemy_scene.instantiate()
		as CharacterBody2D
	)

	if enemy == null:
		return

	if enemy.has_method("configure_kind"):
		enemy.call(
			"configure_kind",
			kind
		)

	enemy.global_position = edges.next_position(
		spawn_half_size
	)

	spawn_parent.add_child(enemy)


func _captain_alive(tree: SceneTree) -> bool:
	return not tree.get_nodes_in_group(
		"captain"
	).is_empty()


func _batch_size(elapsed: float) -> int:
	if elapsed >= 100.0:
		return 3

	if elapsed >= 35.0:
		return 2

	return 1