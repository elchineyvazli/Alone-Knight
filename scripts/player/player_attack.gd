class_name PlayerAttack
extends Node

var previous_state: int = -1
var primary_done: bool = false
var follow_up_done: bool = false
var bash_done: bool = false
var berserk_done: bool = false

var primary_hit_ids: Dictionary = {}

var resolver := PlayerAttackResolver.new()
var berserk_impact := BerserkImpact.new()

func update(
	body: CharacterBody2D,
	combat: PlayerCombat,
	facing: Vector2,
	stats: PlayerStats
) -> void:
	var state: int = combat.current_state()

	if state != previous_state:
		_reset_attack()
		previous_state = state

	if state == PlayerState.ATTACK:
		_update_normal_attack(
			body,
			combat,
			facing,
			stats
		)

	elif state == PlayerState.SHIELD_BASH:
		_update_shield_bash(
			body,
			combat,
			facing,
			stats
		)

	elif state == PlayerState.BERSERK_STRIKE:
		_update_berserk(
			body,
			combat,
			facing,
			stats
		)

func _update_normal_attack(
	body: CharacterBody2D,
	combat: PlayerCombat,
	facing: Vector2,
	stats: PlayerStats
) -> void:
	var progress: float = combat.state_progress()

	if not primary_done and progress >= stats.attack_primary_progress:
		primary_done = true

		var targets: Array[Hurtbox] = MeleeQuery.find_all(
			body,
			body.global_position,
			facing,
			stats.attack_range,
			stats.attack_width
		)

		primary_hit_ids = resolver.hit_many(
			body,
			targets,
			stats.normal_damage(),
			facing,
			stats.attack_knockback,
			0.26,
			1.0
		)

	if not follow_up_done and progress >= stats.follow_up_progress:
		follow_up_done = true

		var target: Hurtbox = NearbyEnemyQuery.find_nearest(
			body,
			body.global_position,
			stats.follow_up_radius,
			primary_hit_ids
		)

		if target != null:
			resolver.hit_one(
				body,
				target,
				stats.normal_damage()
					* stats.follow_up_damage_multiplier,
				facing,
				stats.follow_up_knockback,
				stats.follow_up_stun,
				0.70
			)

func _update_shield_bash(
	body: CharacterBody2D,
	combat: PlayerCombat,
	facing: Vector2,
	stats: PlayerStats
) -> void:
	if (
		bash_done
		or combat.state_progress()
			< stats.shield_bash_hit_progress
	):
		return

	bash_done = true

	var targets: Array[Hurtbox] = MeleeQuery.find_all(
		body,
		body.global_position,
		facing,
		stats.shield_bash_range,
		stats.shield_bash_width
	)

	resolver.hit_many(
		body,
		targets,
		stats.shield_bash_damage,
		facing,
		stats.shield_bash_knockback,
		stats.shield_bash_stun,
		0.0
	)

func _update_berserk(
	body: CharacterBody2D,
	combat: PlayerCombat,
	facing: Vector2,
	stats: PlayerStats
) -> void:
	if berserk_done or combat.state_progress() < 0.16:
		return

	berserk_done = true
	berserk_impact.perform(body, facing, stats)

	BloodSpawner.spawn_hit(
		body,
		body.global_position + facing.normalized() * 90.0,
		facing,
		1.8
	)

func _reset_attack() -> void:
	primary_done = false
	follow_up_done = false
	bash_done = false
	berserk_done = false
	primary_hit_ids.clear()