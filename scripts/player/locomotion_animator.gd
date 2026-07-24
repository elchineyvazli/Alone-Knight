extends Node

var gait: RunGait = RunGait.new()
var pose: RunPose = RunPose.new()

func _ready() -> void:
	pose.configure(get_parent() as Node2D)

func apply(
	speed: float,
	maximum_speed: float,
	state: StringName,
	delta: float
) -> void:
	gait.update(
		speed,
		maximum_speed,
		delta
	)

	pose.apply(gait, state)