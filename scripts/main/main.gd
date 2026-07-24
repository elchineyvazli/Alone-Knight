extends Node2D

const InputSetup = preload(
	"res://scripts/input/input_setup.gd"
)
const TestDummyScene = preload(
	"res://scenes/enemies/test_dummy.tscn"
)
const SurroundManagerScript = preload(
	"res://scripts/enemies/surround/enemy_surround_manager.gd"
)
const WaveSpawnerScript = preload(
	"res://scripts/enemies/spawning/enemy_wave_spawner.gd"
)

func _ready() -> void:
	InputSetup.configure()
	_create_surround_manager()
	_create_wave_spawner()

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
		TestDummyScene,
		self
	)