class_name RunGait
extends RefCounted

const CYCLE_DISTANCE: float = 92.0

var phase: float = 0.0
var speed_ratio: float = 0.0

func update(
	speed: float,
	maximum_speed: float,
	delta: float
) -> void:
	speed_ratio = clampf(
		speed / maxf(maximum_speed, 1.0),
		0.0,
		1.0
	)

	if speed_ratio > 0.03:
		var travelled: float = speed * delta
		var phase_change: float = (
			travelled / CYCLE_DISTANCE
		) * TAU

		phase = fmod(phase + phase_change, TAU)
	else:
		phase = lerp_angle(
			phase,
			0.0,
			clampf(delta * 8.0, 0.0, 1.0)
		)

func stride() -> float:
	return sin(phase)

func front_lift() -> float:
	return maxf(0.0, sin(phase))

func back_lift() -> float:
	return maxf(0.0, -sin(phase))

func body_bounce() -> float:
	return absf(sin(phase * 2.0))

func shoulder_twist() -> float:
	return sin(phase)