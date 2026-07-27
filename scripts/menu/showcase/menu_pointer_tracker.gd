class_name MenuPointerTracker
extends RefCounted

const TAP_DISTANCE := 18.0
const TAP_TIME_MS := 330

var active := false
var index := -1
var origin := Vector2.ZERO
var distance := 0.0
var started_ms := 0
var last_ms := 0


func begin(pointer_index: int, position: Vector2) -> void:
	active = true
	index = pointer_index
	origin = position
	distance = 0.0
	started_ms = Time.get_ticks_msec()
	last_ms = started_ms


func motion(delta_x: float, position: Vector2) -> Vector2:
	var now := Time.get_ticks_msec()
	var elapsed := maxi(now - last_ms, 1)
	distance = maxf(distance, origin.distance_to(position))
	last_ms = now
	return Vector2(delta_x, delta_x / (float(elapsed) / 1000.0))


func matches(pointer_index: int) -> bool:
	return active and index == pointer_index


func finish() -> bool:
	if not active:
		return false

	var elapsed := Time.get_ticks_msec() - started_ms
	var tapped := (
		distance <= TAP_DISTANCE
		and elapsed <= TAP_TIME_MS
	)

	active = false
	index = -1
	return tapped