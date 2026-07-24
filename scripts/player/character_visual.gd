extends Node2D

@onready var locomotion = $LocomotionAnimator
@onready var combat_animator = $CombatAnimator

func update_visual(
	speed: float,
	max_speed: float,
	state: StringName,
	progress: float,
	guarding: bool,
	delta: float
) -> void:
	locomotion.apply(
		speed,
		max_speed,
		state,
		delta
	)

	combat_animator.apply(
		clampf(
			speed / maxf(max_speed, 1.0),
			0.0,
			1.0
		),
		state,
		progress,
		guarding
	)
