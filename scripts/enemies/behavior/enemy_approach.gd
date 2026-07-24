class_name EnemyApproach
extends RefCounted

var current_velocity: Vector2 = Vector2.ZERO

func chase(
	origin: Vector2,
	target_position: Vector2,
	profile: EnemyAttackProfile,
	delta: float,
	stop_distance: float = 8.0
) -> Vector2:
	var offset: Vector2 = target_position - origin

	if offset.length() <= stop_distance:
		return brake(profile, delta)

	var desired: Vector2 = (
		offset.normalized() * profile.move_speed
	)

	current_velocity = current_velocity.move_toward(
		desired,
		profile.acceleration * delta
	)

	return current_velocity

func brake(
	profile: EnemyAttackProfile,
	delta: float
) -> Vector2:
	current_velocity = current_velocity.move_toward(
		Vector2.ZERO,
		profile.braking * delta
	)

	return current_velocity

func reset() -> void:
	current_velocity = Vector2.ZERO