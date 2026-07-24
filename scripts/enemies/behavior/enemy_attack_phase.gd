class_name EnemyAttackPhase
extends RefCounted

var state: int = EnemyAttackState.WAIT
var elapsed: float = 0.0
var wait_remaining: float = 0.35

func tick(delta: float) -> void:
	elapsed += delta

	if state == EnemyAttackState.WAIT:
		wait_remaining = maxf(
			0.0,
			wait_remaining - delta
		)

func enter(next_state: int) -> void:
	state = next_state
	elapsed = 0.0

func begin_wait(duration: float) -> void:
	enter(EnemyAttackState.WAIT)
	wait_remaining = maxf(duration, 0.0)

func wait_finished() -> bool:
	return wait_remaining <= 0.0

func progress(duration: float) -> float:
	if duration <= 0.0:
		return 1.0

	return clampf(
		elapsed / duration,
		0.0,
		1.0
	)