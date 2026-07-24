class_name PlayerDefense
extends Node2D

signal damage_resolved(info, blocked)
signal player_depleted(info)

const GUARD_PATH := "res://scripts/player/defense/player_guard.gd"
const FEEDBACK_PATH := "res://scripts/player/defense/guard_feedback.gd"
const DAMAGE_PATH := "res://scripts/combat/damage_info.gd"
const HEALTH_PATH := "res://scripts/combat/health.gd"
const HURTBOX_PATH := "res://scripts/combat/hurtbox.gd"

const PLAYER_HURTBOX_LAYER: int = 16

var body: CharacterBody2D
var combat: Node
var stats

var health: Node
var hurtbox: Area2D

var guard
var feedback

var damage_script: Script
var health_script: Script
var hurtbox_script: Script

var damage_gate_remaining: float = 0.0

func configure(
	player_body: CharacterBody2D,
	player_combat: Node,
	player_stats,
	character_visual: Node2D
) -> void:
	body = player_body
	combat = player_combat
	stats = player_stats

	damage_script = load(DAMAGE_PATH) as Script
	health_script = load(HEALTH_PATH) as Script
	hurtbox_script = load(HURTBOX_PATH) as Script

	guard = _new_script(GUARD_PATH)
	feedback = _new_script(FEEDBACK_PATH)

	guard.call("configure", stats)
	feedback.call("configure", character_visual)

	_create_health()
	_create_hurtbox()

func receive_damage(
	info,
	facing: Vector2
) -> bool:
	if health == null:
		return false

	if float(health.get("current")) <= 0.0:
		return false

	if damage_gate_remaining > 0.0:
		return false

	var blocked: bool = bool(
		guard.call(
			"blocks",
			body.global_position,
			facing,
			combat.call("is_guarding"),
			info
		)
	)

	var damage: float = (
		float(info.get("amount"))
		* float(stats.enemy_damage_multiplier)
	)
	var knockback: float = float(info.get("knockback"))
	var knockdown: bool = bool(
		info.get("causes_knockdown")
	)

	if blocked:
		damage = float(
			guard.call("reduced_damage", damage)
		)
		knockback = float(
			guard.call("reduced_knockback", knockback)
		)
		knockdown = false
		feedback.call("trigger")

	var resolved = damage_script.new(
		damage,
		info.get("direction"),
		knockback,
		knockdown,
		info.get("source"),
		info.get("stun_time")
	)

	damage_resolved.emit(resolved, blocked)

	var applied: bool = bool(
		health.call("apply_damage", resolved)
	)

	if applied:
		damage_gate_remaining = (
			float(stats.guard_invulnerability_time)
			if blocked
			else float(stats.hit_invulnerability_time)
		)

	return applied

func tick(delta: float) -> void:
	damage_gate_remaining = maxf(
		0.0,
		damage_gate_remaining - delta
	)

	if feedback != null:
		feedback.call("apply", delta)

func current_health() -> float:
	return float(health.get("current"))

func maximum_health() -> float:
	return float(health.get("maximum"))

func reset_health() -> void:
	health.call("reset")

func set_hurtbox_active(active: bool) -> void:
	hurtbox.call("set_active", active)

func start_invulnerability(duration: float) -> void:
	damage_gate_remaining = maxf(duration, 0.0)

func _create_health() -> void:
	health = health_script.new()
	health.name = "Health"
	health.set("maximum", stats.maximum_health)

	health.connect(
		"depleted",
		Callable(self, "_on_health_depleted")
	)

	add_child(health)

func _create_hurtbox() -> void:
	hurtbox = hurtbox_script.new()
	hurtbox.name = "Hurtbox"

	hurtbox.call(
		"configure_layer",
		PLAYER_HURTBOX_LAYER
	)

	var collision := CollisionShape2D.new()
	var shape := CircleShape2D.new()

	shape.radius = float(stats.hurtbox_radius)
	collision.shape = shape

	hurtbox.add_child(collision)
	add_child(hurtbox)

	hurtbox.call("bind", body, health)

func _new_script(path: String):
	var script: Script = load(path) as Script

	if script == null:
		push_error("Could not load script: " + path)
		return null

	return script.new()

func _on_health_depleted(info) -> void:
	player_depleted.emit(info)
