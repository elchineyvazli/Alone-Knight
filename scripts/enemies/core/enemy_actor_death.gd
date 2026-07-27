class_name EnemyActorDeath
extends RefCounted

const DESPAWN_DELAY := 0.65


static func handle(
	actor: CharacterBody2D,
	info: DamageInfo,
	definition: EnemyDefinition,
	ai: EnemyAI,
	reaction: EnemyDamageReaction,
	visual: EnemyVisual,
	hurtbox: Hurtbox
) -> float:
	EnemyBerserkReward.grant(definition, info)
	RunKillReporter.report(actor, info, definition.kind)
	EnemyXpReward.grant(actor, info, definition.kind)
	EnemyDropSpawner.spawn_for_enemy(
		actor, definition.kind, actor.global_position
	)
	_disable_actor(actor, ai, reaction, visual, hurtbox)
	return Time.get_ticks_msec() / 1000.0 + DESPAWN_DELAY


static func _disable_actor(
	actor: CharacterBody2D,
	ai: EnemyAI,
	reaction: EnemyDamageReaction,
	visual: EnemyVisual,
	hurtbox: Hurtbox
) -> void:
	ai.cancel(2.0)
	reaction.reset(visual)
	actor.velocity = Vector2.ZERO
	actor.visible = false
	actor.collision_layer = 0
	actor.collision_mask = 0
	hurtbox.set_active(false)
