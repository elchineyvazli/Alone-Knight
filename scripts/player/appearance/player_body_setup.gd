class_name PlayerBodySetup
extends RefCounted

static func apply(
	body: CharacterBody2D,
	visual: Node2D,
	stats: PlayerStats
) -> void:
	visual.scale = Vector2.ONE * stats.visual_scale

	var collision: CollisionShape2D = body.get_node(
		"CollisionShape2D"
	) as CollisionShape2D

	if collision == null:
		return

	var circle: CircleShape2D = (
		collision.shape as CircleShape2D
	)

	if circle != null:
		circle.radius = stats.body_collision_radius