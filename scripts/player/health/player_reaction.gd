class_name PlayerReaction
extends Node

var body: CharacterBody2D
var combat: PlayerCombat
var defense: PlayerDefense
var stats: PlayerStats

var spawn_position: Vector2
var knockback_velocity: Vector2 = Vector2.ZERO
var state_timer: float = 0.0

var view: PlayerReactionView = PlayerReactionView.new()


func configure(
	player_body: CharacterBody2D,
	player_combat: PlayerCombat,
	player_defense: PlayerDefense,
	player_stats: PlayerStats,
	character_visual: Node2D
) -> void:
	body = player_body
	combat = player_combat
	defense = player_defense
	stats = player_stats
	spawn_position = body.global_position

	view.configure(
		character_visual
	)

	defense.damage_resolved.connect(
		_on_damage_resolved
	)

	defense.player_depleted.connect(
		_on_player_depleted
	)


func tick(delta: float) -> void:
	view.tick(delta)

	state_timer = maxf(
		0.0,
		state_timer - delta
	)

	var state: int = combat.current_state()

	if (
		state == PlayerState.HURT
		and state_timer <= 0.0
	):
		_recover()

	elif (
		state == PlayerState.KNOCKED_DOWN
		and state_timer <= 0.0
	):
		_recover()


func owns_motion() -> bool:
	var state: int = combat.current_state()

	return (
		state == PlayerState.HURT
		or state == PlayerState.KNOCKED_DOWN
		or state == PlayerState.DEAD
	)


func apply_motion(delta: float) -> void:
	body.velocity = knockback_velocity
	body.move_and_slide()

	knockback_velocity = (
		knockback_velocity.move_toward(
			Vector2.ZERO,
			stats.player_knockback_drag * delta
		)
	)


func rotation_offset() -> float:
	return view.rotation_offset(
		combat.current_state()
	)


func visual_scale() -> Vector2:
	return view.visual_scale(
		combat.current_state()
	)


func visual_tint() -> Color:
	return view.visual_tint(
		combat.current_state()
	)


func revive() -> void:
	body.global_position = spawn_position
	body.velocity = Vector2.ZERO

	body.collision_layer = 1
	body.collision_mask = 2

	defense.reset_health()

	defense.start_invulnerability(
		stats.respawn_invulnerability_time
	)

	defense.set_hurtbox_active(true)

	knockback_velocity = Vector2.ZERO
	state_timer = 0.0

	view.reset()
	combat.force_state(
		PlayerState.IDLE
	)


func _on_damage_resolved(
	info: DamageInfo,
	blocked: bool
) -> void:
	if blocked:
		return

	view.flash_hit()

	if combat.is_berserking():
		return

	knockback_velocity = (
		info.direction
		* info.knockback
	)

	if info.causes_knockdown:
		state_timer = maxf(
			stats.knockdown_time,
			info.stun_time
		)

		combat.force_state(
			PlayerState.KNOCKED_DOWN
		)

	else:
		state_timer = maxf(
			stats.hurt_time,
			info.stun_time
		)

		combat.force_state(
			PlayerState.HURT
		)


func _on_player_depleted(
	info: DamageInfo
) -> void:
	state_timer = 0.0

	knockback_velocity = (
		info.direction
		* maxf(
			info.knockback,
			160.0
		)
	)

	combat.force_state(
		PlayerState.DEAD
	)

	defense.set_hurtbox_active(false)

	body.collision_layer = 0
	body.collision_mask = 0


func _recover() -> void:
	knockback_velocity = Vector2.ZERO

	combat.force_state(
		PlayerState.IDLE
	)