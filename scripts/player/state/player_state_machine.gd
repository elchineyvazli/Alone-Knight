class_name PlayerStateMachine
extends RefCounted

var current: int = PlayerState.IDLE
var elapsed: float = 0.0

func change(next_state: int) -> void:
	if current == next_state:
		return

	current = next_state
	elapsed = 0.0

func restart(next_state: int) -> void:
	current = next_state
	elapsed = 0.0

func tick(delta: float) -> void:
	elapsed += delta

func is_state(expected_state: int) -> bool:
	return current == expected_state

func progress(duration: float) -> float:
	if duration <= 0.0:
		return 0.0

	return clampf(elapsed / duration, 0.0, 1.0)
