class_name MenuCharacterTurnModel
extends RefCounted

const DRAG_SENSITIVITY := 0.0038
const MAX_RELEASE_SPEED := 3.2
const FRICTION := 5.8
const SNAP_SPEED := 2.6
const LIMIT := 0.92

var yaw := 0.0
var velocity := 0.0
var dragging := false
var target_yaw := 0.0
var target_active := false


func begin_drag() -> void:
	dragging = true
	velocity = 0.0
	target_active = false


func drag(delta_x: float, speed_x: float) -> void:
	dragging = true
	target_active = false
	yaw = clampf(
		yaw + delta_x * DRAG_SENSITIVITY,
		-LIMIT,
		LIMIT
	)
	velocity = clampf(
		speed_x * DRAG_SENSITIVITY,
		-MAX_RELEASE_SPEED,
		MAX_RELEASE_SPEED
	)


func nudge(direction: float) -> void:
	dragging = false
	velocity = 0.0
	target_active = false
	yaw = clampf(
		yaw + signf(direction) * 0.34,
		-LIMIT,
		LIMIT
	)


func reset_front() -> void:
	dragging = false
	velocity = 0.0
	target_yaw = 0.0
	target_active = true


func end_drag() -> void:
	dragging = false


func tick(delta: float) -> bool:
	var previous := yaw
	if dragging:
		return not is_equal_approx(previous, yaw)
	if target_active:
		yaw = move_toward(yaw, target_yaw, SNAP_SPEED * 1.35 * delta)
		if is_equal_approx(yaw, target_yaw):
			target_active = false
		return not is_equal_approx(previous, yaw)
	if absf(velocity) > 0.015:
		yaw = clampf(yaw + velocity * delta, -LIMIT, LIMIT)
		velocity = move_toward(velocity, 0.0, FRICTION * delta)
		if absf(yaw) >= LIMIT:
			velocity = 0.0
	else:
		var target := clampf(snappedf(yaw, 0.46), -LIMIT, LIMIT)
		yaw = move_toward(yaw, target, SNAP_SPEED * delta)
	return not is_equal_approx(previous, yaw)
