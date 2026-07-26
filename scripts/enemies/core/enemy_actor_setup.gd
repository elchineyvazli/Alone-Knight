class_name EnemyActorSetup
extends RefCounted

static func apply(
	actor: CharacterBody2D,
	definition: EnemyDefinition,
	health: Health,
	hurtbox: Hurtbox,
	visual: EnemyVisual,
	health_bar: Node2D
) -> void:
	actor.name = definition.display_name

	health.maximum = definition.maximum_health
	health.reset()

	_configure_body(actor, definition)
	_configure_hurtbox(hurtbox, definition)

	visual.configure(definition)

	health_bar.position = Vector2(
		0.0,
		-35.0 * definition.visual_scale
	)

	if definition.captain:
		actor.add_to_group("captain")

static func _configure_body(
	actor: CharacterBody2D,
	definition: EnemyDefinition
) -> void:
	var collision := actor.get_node(
		"CollisionShape2D"
	) as CollisionShape2D

	var shape := collision.shape.duplicate() as CircleShape2D
	shape.radius = definition.body_radius
	collision.shape = shape

static func _configure_hurtbox(
	hurtbox: Hurtbox,
	definition: EnemyDefinition
) -> void:
	var collision := hurtbox.get_node(
		"CollisionShape2D"
	) as CollisionShape2D

	var shape := collision.shape.duplicate() as CircleShape2D
	shape.radius = definition.hurtbox_radius
	collision.shape = shape