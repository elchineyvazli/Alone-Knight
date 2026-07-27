class_name EnemyWaveSpawner
extends Node

var enemy_scene: PackedScene
var spawn_parent: Node2D
var run_stats: Node

var spawn_half_size := Vector2(
	1160.0,
	760.0
)
var maximum_alive: int = 55

var active: bool = false
var elapsed: float = 0.0
var spawn_timer: float = 0.65
var next_captain_time: float = 45.0

var cycle := EnemySpawnCycle.new()


func _ready() -> void:
	add_to_group("enemy_wave_spawner")


func configure(
	scene: PackedScene,
	parent: Node2D
) -> void:
	enemy_scene = scene
	spawn_parent = parent

	cycle.configure(
		enemy_scene,
		spawn_parent,
		spawn_half_size,
		maximum_alive
	)

	_bind_run_stats()


func _process(delta: float) -> void:
	if not active:
		return

	var tree := _tree_or_null()

	if (
		tree == null
		or not cycle.runtime_is_valid()
	):
		active = false
		return

	elapsed += delta
	spawn_timer -= delta

	if spawn_timer > 0.0:
		return

	spawn_timer = cycle.current_interval(
		elapsed
	)

	next_captain_time = cycle.spawn_batch(
		tree,
		elapsed,
		next_captain_time
	)


func stop_for_scene_change() -> void:
	active = false
	set_process(false)


func _bind_run_stats() -> void:
	var tree := _tree_or_null()

	if tree == null:
		return

	run_stats = tree.get_first_node_in_group(
		"run_stats"
	)

	if run_stats == null:
		call_deferred("_bind_run_stats")
		return

	_connect_run_signal(
		&"run_started",
		&"_on_run_started"
	)

	_connect_run_signal(
		&"run_ended",
		&"_on_run_ended"
	)


func _connect_run_signal(
	signal_name: StringName,
	method_name: StringName
) -> void:
	var callback := Callable(
		self,
		method_name
	)

	if run_stats.is_connected(
		signal_name,
		callback
	):
		return

	run_stats.connect(
		signal_name,
		callback
	)


func _on_run_started() -> void:
	var tree := _tree_or_null()

	if (
		tree == null
		or not cycle.runtime_is_valid()
	):
		return

	EnemyArenaCleaner.clear(
		tree,
		spawn_parent
	)

	elapsed = 0.0
	spawn_timer = 0.65
	next_captain_time = 45.0

	active = true
	set_process(true)


func _on_run_ended(
	_kills: int,
	_elapsed_time: float
) -> void:
	active = false

	var tree := _tree_or_null()

	if tree != null:
		EnemyArenaCleaner.clear(
			tree,
			spawn_parent
		)


func _tree_or_null() -> SceneTree:
	if not is_inside_tree():
		return null

	return get_tree()


func _exit_tree() -> void:
	active = false
	run_stats = null
	spawn_parent = null
