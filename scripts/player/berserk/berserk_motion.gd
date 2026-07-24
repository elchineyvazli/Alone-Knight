class_name BerserkMotion
extends RefCounted

var direction: Vector2 = Vector2.RIGHT
var start_position: Vector2 = Vector2.ZERO
var destination: Vector2 = Vector2.ZERO
var elapsed: float = 0.0
var duration: float = 0.40
var target: Hurtbox

func begin(
	body: CharacterBody2D,
	facing: Vector2,
	stats: PlayerStats
) -> void:
	direction = facing.normalized()

	if direction == Vector2.ZERO:
		direction = Vector2.RIGHT

	target = BerserkTargeting.find_target(
		body,
		direction,
		stats.berserk_distance,
		stats.berserk_lane_width
	)

	start_position = body.global_position

	destination = BerserkTargeting.destination_for(
		body,
		target,
		direction,
		stats.berserk_distance,
		stats.berserk_stop_distance
	)

	elapsed = 0.0
	duration = maxf(
		stats.berserk_dash_time,
		0.01
	)

func step(
	body: CharacterBody2D,
	delta: float
) -> void:
	elapsed = minf(elapsed + delta, duration)

	var progress: float = elapsed / duration

	var eased: float = 1.0 - float(
		pow(1.0 - progress, 5.0)
	)

	var desired: Vector2 = start_position.lerp(
		destination,
		eased
	)

	var motion: Vector2 = (
		desired - body.global_position
	)

	if motion.length() <= 0.01:
		body.velocity = Vector2.ZERO
		return

	body.velocity = motion / maxf(delta, 0.001)

	var collision: KinematicCollision2D = (
		body.move_and_collide(motion)
	)

	if collision != null:
		destination = body.global_position
		start_position = body.global_position
		elapsed = duration
		body.velocity = Vector2.ZERO

func stop(body: CharacterBody2D) -> void:
	body.velocity = Vector2.ZERO