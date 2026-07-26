class_name CaptainDefinition
extends RefCounted

static func build() -> EnemyDefinition:
	var definition := EnemyDefinition.new()

	definition.kind = EnemyKind.CAPTAIN
	definition.display_name = "Captain"
	definition.captain = true

	definition.maximum_health = 460.0
	definition.move_speed = 102.0

	definition.attack_start_distance = 112.0
	definition.attack_range = 138.0
	definition.attack_width = 104.0
	definition.preferred_distance = 103.0

	definition.windup_time = 0.62
	definition.commit_progress = 0.42
	definition.hit_progress = 0.70
	definition.recovery_time = 0.72

	definition.normal_damage = 29.0
	definition.heavy_damage = 52.0
	definition.heavy_every = 2

	definition.normal_knockback = 235.0
	definition.heavy_knockback = 540.0

	definition.damage_taken_multiplier = 0.75
	definition.knockback_multiplier = 0.50
	definition.stun_multiplier = 0.68
	definition.knockdown_threshold = 570.0

	definition.visual_scale = 1.42
	definition.body_radius = 28.0
	definition.hurtbox_radius = 31.0

	definition.armor_color = Color("9a3330")
	definition.accent_color = Color("d1aa50")
	definition.cape_color = Color("651c20")

	return definition