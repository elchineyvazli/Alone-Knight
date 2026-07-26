extends Control

@onready var kills_label: Label = $Kills
@onready var time_label: Label = $Time

var run_stats: Node


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	_find_run_stats()


func _process(_delta: float) -> void:
	if run_stats == null or not is_instance_valid(run_stats):
		_find_run_stats()

	if run_stats == null:
		kills_label.text = "KILLS 0"
		time_label.text = "TIME 00:00"
		return

	var kills: int = int(
		run_stats.get("kills")
	)

	var formatted_time: String = String(
		run_stats.call("formatted_time")
	)

	kills_label.text = "KILLS %d" % kills
	time_label.text = "TIME %s" % formatted_time


func _find_run_stats() -> void:
	run_stats = get_tree().get_first_node_in_group(
		"run_stats"
	)