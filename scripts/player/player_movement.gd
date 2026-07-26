class_name PlayerMovement
extends Node

var move_speed: float = 245.0
var acceleration: float = 1450.0
var deceleration: float = 1750.0
var enemy_push_speed: float = 145.0

@export var arena_half_size := Vector2(1240.0, 840.0)

func configure(stats: PlayerStats) -> void:
	move_speed = stats.move_speed
	acceleration = stats.move_acceleration
	deceleration = stats.move_deceleration
	enemy_push_speed = stats.enemy_push_speed

func move_character(
	body: CharacterBody2D,
	direction: Vector2,
	speed_scale: float,
	delta: float
) -> void:
	var safe_direction: Vector2 = direction.limit_length(1.0)

	var target_velocity: Vector2 = (
		safe_direction * move_speed * speed_scale
	)

	var rate: float = (
		acceleration
		if safe_direction.length_squared() > 0.01
		else deceleration
	)

	body.velocity = body.velocity.move_toward(
		target_velocity,
		rate * delta
	)

	body.move_and_slide()
	_push_touching_enemies(body, safe_direction, delta)
	clamp_to_arena(body)

func clamp_to_arena(body: CharacterBody2D) -> void:
	body.global_position.x = clampf(
		body.global_position.x,
		-arena_half_size.x,
		arena_half_size.x
	)

	body.global_position.y = clampf(
		body.global_position.y,
		-arena_half_size.y,
		arena_half_size.y
	)

func _push_touching_enemies(
	body: CharacterBody2D,
	move_direction: Vector2,
	delta: float
) -> void:
	for index: int in range(
		body.get_slide_collision_count()
	):
		var collision := body.get_slide_collision(index)
		var collider: Object = collision.get_collider()

		if not collider is CharacterBody2D:
			continue

		var enemy := collider as CharacterBody2D

		if not enemy.is_in_group("enemy"):
			continue

		var away: Vector2 = (
			enemy.global_position - body.global_position
		).normalized()

		var push_direction: Vector2 = (
			away + move_direction * 0.70
		).normalized()

		enemy.global_position += (
			push_direction * enemy_push_speed * delta
		)
