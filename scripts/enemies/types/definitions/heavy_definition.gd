class_name HeavyDefinition
extends RefCounted

static func build() -> EnemyDefinition:
	var definition := EnemyDefinition.new()

	definition.kind = EnemyKind.HEAVY
	definition.display_name = "Heavy Soldier"

	definition.maximum_health = 280.0
	definition.move_speed = 76.0
	definition.acceleration = 520.0

	definition.attack_start_distance = 100.0
	definition.attack_range = 122.0
	definition.attack_width = 88.0
	definition.preferred_distance = 94.0

	definition.windup_time = 0.92
	definition.commit_progress = 0.32
	definition.hit_progress = 0.77
	definition.recovery_time = 1.05

	definition.normal_damage = 23.0
	definition.heavy_damage = 40.0
	definition.heavy_every = 3

	definition.normal_knockback = 190.0
	definition.heavy_knockback = 430.0

	definition.damage_taken_multiplier = 0.85
	definition.knockback_multiplier = 0.38
	definition.stun_multiplier = 0.55
	definition.knockdown_threshold = 500.0

	definition.visual_scale = 1.24
	definition.body_radius = 26.0
	definition.hurtbox_radius = 28.0

	definition.armor_color = Color("4e565e")
	definition.accent_color = Color("262c31")

	return definition