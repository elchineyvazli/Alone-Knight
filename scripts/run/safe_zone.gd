class_name SafeZone
extends Area2D

signal player_left_safe_zone

var run_stats: Node
var armed: bool = true
var scene_change_pending: bool = false


func _ready() -> void:
	add_to_group("safe_zone")

	body_exited.connect(
		_on_body_exited
	)

	call_deferred("_bind_run_stats")


func _process(_delta: float) -> void:
	if scene_change_pending:
		return

	if (
		run_stats == null
		or not is_instance_valid(run_stats)
	):
		_bind_run_stats()


func disable_for_scene_change() -> void:
	scene_change_pending = true
	armed = false
	monitoring = false
	set_process(false)


func _bind_run_stats() -> void:
	if scene_change_pending or not is_inside_tree():
		return

	var tree := get_tree()

	if tree == null:
		return

	var found: Node = tree.get_first_node_in_group(
		"run_stats"
	)

	if found == null or run_stats == found:
		return

	run_stats = found

	var armed_callable := Callable(
		self,
		"_on_run_armed"
	)

	if not run_stats.is_connected(
		"run_armed",
		armed_callable
	):
		run_stats.connect(
			"run_armed",
			armed_callable
		)

	armed = not bool(
		run_stats.get("running")
	)


func _on_body_exited(body: Node2D) -> void:
	if scene_change_pending or not armed:
		return

	if not body.is_in_group("player"):
		return

	if (
		run_stats == null
		or not is_instance_valid(run_stats)
	):
		return

	if not run_stats.has_method("begin_run"):
		return

	armed = false
	run_stats.call("begin_run")
	player_left_safe_zone.emit()


func _on_run_armed() -> void:
	if not scene_change_pending:
		armed = true


func _exit_tree() -> void:
	scene_change_pending = true
	armed = false
	run_stats = null
