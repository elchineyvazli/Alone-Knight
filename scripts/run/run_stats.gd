class_name RunStats
extends Node

signal run_armed
signal run_started

signal run_ended(
	kills: int,
	elapsed_time: float
)

signal kill_recorded(
	total_kills: int,
	enemy_kind: int
)

var kills: int = 0
var elapsed_time: float = 0.0
var run_xp_earned: int = 0

var running: bool = false
var armed: bool = false

var kills_by_kind: Dictionary = {}

var player: Node
var defense: Node
var progression: Node

var player_bound: bool = false
var start_total_xp: int = 0


func _ready() -> void:
	add_to_group("run_stats")

	call_deferred(
		"_bind_systems"
	)


func _process(delta: float) -> void:
	if not player_bound or progression == null:
		_bind_systems()

	if running:
		elapsed_time += delta


func arm_new_run() -> void:
	kills = 0
	elapsed_time = 0.0
	run_xp_earned = 0
	start_total_xp = 0

	kills_by_kind.clear()

	running = false
	armed = true

	run_armed.emit()


func begin_run() -> void:
	if running or not armed:
		return

	armed = false
	running = true

	_snapshot_starting_xp()
	run_started.emit()


func start_new_run() -> void:
	arm_new_run()
	begin_run()


func stop_run() -> void:
	if not running:
		return

	_update_earned_xp()

	running = false
	armed = false

	GameSave.record_run_result(
		kills,
		elapsed_time
	)

	run_ended.emit(
		kills,
		elapsed_time
	)


func record_kill(enemy_kind: int) -> void:
	if not running:
		return

	kills += 1

	var previous: int = int(
		kills_by_kind.get(
			enemy_kind,
			0
		)
	)

	kills_by_kind[enemy_kind] = previous + 1

	GameSave.record_kill(
		enemy_kind
	)

	kill_recorded.emit(
		kills,
		enemy_kind
	)


func formatted_time() -> String:
	var total_seconds: int = int(
		elapsed_time
	)

	var minutes: int = (
		total_seconds / 60
	)

	var seconds: int = (
		total_seconds % 60
	)

	return "%02d:%02d" % [
		minutes,
		seconds
	]


func kill_count_for(enemy_kind: int) -> int:
	return int(
		kills_by_kind.get(
			enemy_kind,
			0
		)
	)


func _bind_systems() -> void:
	if progression == null:
		progression = (
			get_tree()
			.get_first_node_in_group(
				"player_progression"
			)
		)

	if player_bound:
		return

	player = get_tree().get_first_node_in_group(
		"player"
	)

	if player == null:
		return

	defense = player.get_node_or_null(
		"Defense"
	)

	if defense == null:
		return

	if progression == null:
		return

	defense.player_depleted.connect(
		_on_player_depleted
	)

	player_bound = true
	arm_new_run()


func _snapshot_starting_xp() -> void:
	if progression == null:
		start_total_xp = 0
		return

	start_total_xp = int(
		progression.call(
			"total_xp_earned"
		)
	)


func _update_earned_xp() -> void:
	if progression == null:
		run_xp_earned = 0
		return

	var ending_total: int = int(
		progression.call(
			"total_xp_earned"
		)
	)

	run_xp_earned = maxi(
		ending_total - start_total_xp,
		0
	)


func _on_player_depleted(_info) -> void:
	stop_run()
