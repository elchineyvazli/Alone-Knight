class_name EnemyWaveSpawner
extends Node

var enemy_scene: PackedScene
var spawn_parent: Node2D

var spawn_half_size: Vector2 = Vector2(1160.0, 760.0)
var maximum_alive: int = 55

var elapsed: float = 0.0
var spawn_timer: float = 0.25

var edges: EnemySpawnEdges = EnemySpawnEdges.new()

func configure(
	scene: PackedScene,
	parent: Node2D
) -> void:
	enemy_scene = scene
	spawn_parent = parent

func _process(delta: float) -> void:
	if enemy_scene == null or spawn_parent == null:
		return

	elapsed += delta
	spawn_timer -= delta

	if spawn_timer > 0.0:
		return

	spawn_timer = _current_interval()
	_spawn_batch()

func _spawn_batch() -> void:
	var alive: int = get_tree().get_nodes_in_group(
		"enemy"
	).size()

	var available: int = maximum_alive - alive
	var amount: int = mini(_current_batch_size(), available)

	for index: int in range(amount):
		_spawn_one()

func _spawn_one() -> void:
	var enemy: CharacterBody2D = (
		enemy_scene.instantiate() as CharacterBody2D
	)

	if enemy == null:
		return

	enemy.global_position = edges.next_position(
		spawn_half_size
	)

	spawn_parent.add_child(enemy)

func _current_interval() -> float:
	var difficulty: float = clampf(
		elapsed / 150.0,
		0.0,
		1.0
	)

	return lerpf(0.72, 0.22, difficulty)

func _current_batch_size() -> int:
	if elapsed >= 100.0:
		return 3

	if elapsed >= 35.0:
		return 2

	return 1