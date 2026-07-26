class_name MenuCharacterTurnModel
extends RefCounted

const DRAG_SENSITIVITY: float = 0.0032
const MAX_RELEASE_SPEED: float = 2.8
const FRICTION: float = 5.4
const SNAP_SPEED: float = 2.2
const SNAP_STEPS: float = 3.0

var yaw: float = 0.0
var velocity: float = 0.0
var dragging: bool = false


func begin_drag() -> void:
	dragging = true
	velocity = 0.0


func drag(
	delta_x: float,
	speed_x: float
) -> void:
	dragging = true
	yaw = clampf(
		yaw + delta_x * DRAG_SENSITIVITY,
		-1.0,
		1.0
	)

	velocity = clampf(
		speed_x * DRAG_SENSITIVITY,
		-MAX_RELEASE_SPEED,
		MAX_RELEASE_SPEED
	)


func end_drag() -> void:
	dragging = false


func tick(delta: float) -> bool:
	var previous: float = yaw

	if dragging:
		return not is_equal_approx(previous, yaw)

	if absf(velocity) > 0.015:
		yaw = clampf(
			yaw + velocity * delta,
			-1.0,
			1.0
		)

		velocity = move_toward(
			velocity,
			0.0,
			FRICTION * delta
		)

		if absf(yaw) >= 0.999:
			velocity = 0.0
	else:
		var target: float = (
			round(yaw * SNAP_STEPS)
			/ SNAP_STEPS
		)

		yaw = move_toward(
			yaw,
			target,
			SNAP_SPEED * delta
		)

	return not is_equal_approx(previous, yaw)