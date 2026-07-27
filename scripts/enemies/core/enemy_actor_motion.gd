class_name EnemyActorMotion
extends RefCounted


static func tick(
	actor: CharacterBody2D,
	delta: float,
	dead: bool,
	dead_until: float,
	ai: EnemyAI,
	reaction: EnemyDamageReaction,
	visual: EnemyVisual
) -> void:
	if dead:
		_process_death(actor, dead_until)
		return
	reaction.tick(delta, visual)
	if reaction.owns_motion():
		actor.velocity = reaction.motion_velocity()
		actor.move_and_slide()
		_update_visual(actor, ai, visual, delta)
		return
	actor.velocity = ai.tick(delta) + reaction.motion_velocity()
	actor.move_and_slide()
	visual.update_locomotion(
		actor.velocity.length(),
		ai.maximum_move_speed(),
		delta
	)


static func _process_death(
	actor: CharacterBody2D,
	dead_until: float
) -> void:
	var now := Time.get_ticks_msec() / 1000.0
	if now >= dead_until:
		actor.queue_free()


static func _update_visual(
	actor: CharacterBody2D,
	ai: EnemyAI,
	visual: EnemyVisual,
	delta: float
) -> void:
	visual.update_locomotion(
		0.0,
		ai.maximum_move_speed(),
		delta
	)
