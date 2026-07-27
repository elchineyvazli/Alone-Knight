class_name EnemyActorBootstrap
extends RefCounted


static func setup(
	actor: CharacterBody2D,
	definition: EnemyDefinition,
	health: Health,
	hurtbox: Hurtbox,
	visual: EnemyVisual,
	health_bar: Node2D
) -> EnemyAI:
	hurtbox.bind(actor, health)
	_connect_health(actor, health)
	EnemyActorSetup.apply(
		actor, definition, health, hurtbox, visual, health_bar
	)
	var surround := EnemySurroundAgent.new()
	surround.name = "SurroundAgent"
	actor.add_child(surround)
	surround.configure(actor)
	var separation := EnemySeparation.new()
	var ai := EnemyAI.new()
	ai.name = "EnemyAI"
	actor.add_child(ai)
	ai.configure(
		actor, visual, definition, surround, separation
	)
	_create_captain_challenge(actor, definition)
	return ai


static func _connect_health(
	actor: CharacterBody2D,
	health: Health
) -> void:
	health.changed.connect(
		Callable(actor, "_on_health_changed")
	)
	health.damaged.connect(
		Callable(actor, "_on_damaged")
	)
	health.depleted.connect(
		Callable(actor, "_on_depleted")
	)


static func _create_captain_challenge(
	actor: CharacterBody2D,
	definition: EnemyDefinition
) -> void:
	if not definition.captain:
		return
	var challenge := CaptainChallenge.new()
	challenge.name = "CaptainChallenge"
	actor.add_child(challenge)
	challenge.configure(actor)
