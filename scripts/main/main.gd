extends Node2D

const InputSetup = preload(
	"res://scripts/input/input_setup.gd"
)

const EnemyScene = preload(
	"res://scenes/enemies/enemy.tscn"
)

const ProgressionScript = preload(
	"res://scripts/progression/player_progression.gd"
)

const RunStatsScript = preload(
	"res://scripts/run/run_stats.gd"
)

const SurroundManagerScript = preload(
	"res://scripts/enemies/surround/enemy_surround_manager.gd"
)

const WaveSpawnerScript = preload(
	"res://scripts/enemies/spawning/enemy_wave_spawner.gd"
)


func _ready() -> void:
	InputSetup.configure()

	_create_progression()
	_create_run_stats()
	_create_surround_manager()
	_create_wave_spawner()


func _create_progression() -> void:
	var progression: Node = ProgressionScript.new()
	progression.name = "PlayerProgression"
	add_child(progression)


func _create_run_stats() -> void:
	var run_stats: Node = RunStatsScript.new()
	run_stats.name = "RunStats"
	add_child(run_stats)


func _create_surround_manager() -> void:
	var manager: Node = SurroundManagerScript.new()
	manager.name = "EnemySurroundManager"
	add_child(manager)


func _create_wave_spawner() -> void:
	var spawner: Node = WaveSpawnerScript.new()
	spawner.name = "EnemyWaveSpawner"
	add_child(spawner)

	spawner.call(
		"configure",
		EnemyScene,
		self
	)