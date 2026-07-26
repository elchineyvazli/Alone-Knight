extends Control

const MAIN_MENU_SCENE := "res://scenes/main_menu.tscn"

@onready var card: Control = $Card
@onready var title_label: Label = $Card/Title
@onready var stats_label: Label = $Card/Stats
@onready var breakdown_label: Label = $Card/Breakdown
@onready var play_again_button: Button = $Card/PlayAgain
@onready var main_menu_button: Button = $Card/MainMenu

var run_stats: Node
var player: Node
var progression: Node


func _ready() -> void:
	add_to_group("run_result_screen")
	visible = false

	play_again_button.pressed.connect(
		_on_play_again_pressed
	)

	main_menu_button.pressed.connect(
		_on_main_menu_pressed
	)

	MenuButtonStyler.apply([
		play_again_button,
		main_menu_button
	])

	call_deferred("_bind_systems")


func _process(_delta: float) -> void:
	if run_stats == null:
		_bind_systems()


func _bind_systems() -> void:
	run_stats = get_tree().get_first_node_in_group(
		"run_stats"
	)

	player = get_tree().get_first_node_in_group(
		"player"
	)

	progression = get_tree().get_first_node_in_group(
		"player_progression"
	)

	if run_stats == null:
		return

	var ended_callable := Callable(
		self,
		"_on_run_ended"
	)

	if not run_stats.is_connected(
		"run_ended",
		ended_callable
	):
		run_stats.connect(
			"run_ended",
			ended_callable
		)


func _on_run_ended(
	kills: int,
	elapsed_time: float
) -> void:
	_refresh_results(kills, elapsed_time)
	_show_results()


func _refresh_results(
	kills: int,
	elapsed_time: float
) -> void:
	var earned_xp: int = int(
		run_stats.get("run_xp_earned")
	)

	var level_value: int = 1

	if progression != null:
		level_value = int(
			progression.get("level")
		)

	title_label.text = "YOU HAVE FALLEN"

	stats_label.text = (
		"TIME              %s\n"
		+ "KILLS             %d\n"
		+ "XP EARNED         +%d\n"
		+ "CURRENT LEVEL     %d"
	) % [
		_format_time(elapsed_time),
		kills,
		earned_xp,
		level_value
	]

	breakdown_label.text = (
		"SWORDSMAN  %d     SPEARMAN  %d\n"
		+ "ARCHER  %d     HEAVY  %d     CAPTAIN  %d"
	) % [
		_kill_count(EnemyKind.SWORDSMAN),
		_kill_count(EnemyKind.SPEARMAN),
		_kill_count(EnemyKind.ARCHER),
		_kill_count(EnemyKind.HEAVY),
		_kill_count(EnemyKind.CAPTAIN)
	]


func _kill_count(enemy_kind: int) -> int:
	if run_stats == null:
		return 0

	return int(
		run_stats.call(
			"kill_count_for",
			enemy_kind
		)
	)


func _format_time(value: float) -> String:
	var total_seconds: int = int(value)

	return "%02d:%02d" % [
		total_seconds / 60,
		total_seconds % 60
	]


func _show_results() -> void:
	visible = true
	modulate.a = 0.0

	card.pivot_offset = card.size * 0.5
	card.scale = Vector2(0.86, 0.86)

	var tween := create_tween()
	tween.set_trans(Tween.TRANS_BACK)
	tween.set_ease(Tween.EASE_OUT)

	tween.tween_property(
		self,
		"modulate:a",
		1.0,
		0.18
	)

	tween.parallel().tween_property(
		card,
		"scale",
		Vector2.ONE,
		0.24
	)


func _on_play_again_pressed() -> void:
	if player == null or run_stats == null:
		return

	visible = false
	player.call("revive_for_new_run")
	run_stats.call("arm_new_run")


func _on_main_menu_pressed() -> void:
	get_tree().paused = false

	get_tree().change_scene_to_file(
		MAIN_MENU_SCENE
	)