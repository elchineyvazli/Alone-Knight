class_name PlayerBleeding
extends Node

var body: Node2D
var defense: Node
var bleed_timer: float = 0.0

func configure(
	player_body: Node2D,
	player_defense: Node
) -> void:
	body = player_body
	defense = player_defense

func _process(delta: float) -> void:
	if body == null or defense == null:
		return

	var maximum: float = float(
		defense.call("maximum_health")
	)

	var current: float = float(
		defense.call("current_health")
	)

	if maximum <= 0.0 or current <= 0.0:
		return

	var ratio: float = current / maximum

	if ratio > 0.60:
		bleed_timer = 0.0
		return

	bleed_timer -= delta

	if bleed_timer > 0.0:
		return

	var severity: float = clampf(
		(0.60 - ratio) / 0.60,
		0.0,
		1.0
	)

	bleed_timer = lerpf(1.20, 0.20, severity)

	var direction: Vector2 = -body.global_transform.x

	if body is CharacterBody2D:
		var moving_body := body as CharacterBody2D

		if moving_body.velocity.length_squared() > 1.0:
			direction = -moving_body.velocity.normalized()

	BloodSpawner.spawn_wound(
		body,
		body.global_position + Vector2(
			randf_range(-8.0, 8.0),
			randf_range(-7.0, 7.0)
		),
		direction
	)