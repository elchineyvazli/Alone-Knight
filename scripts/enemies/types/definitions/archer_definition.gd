class_name ArcherDefinition
extends RefCounted

static func build() -> EnemyDefinition:
	var definition := EnemyDefinition.new()

	definition.kind = EnemyKind.ARCHER
	definition.display_name = "Archer"

	definition.maximum_health = 78.0
	definition.move_speed = 106.0

	definition.ranged = true
	definition.projectile_speed = 680.0

	definition.attack_start_distance = 475.0
	definition.attack_range = 550.0
	definition.attack_width = 38.0
	definition.preferred_distance = 365.0
	definition.retreat_distance = 215.0

	definition.windup_time = 0.86
	definition.commit_progress = 0.55
	definition.hit_progress = 0.82
	definition.recovery_time = 1.00

	definition.normal_damage = 14.0
	definition.heavy_damage = 21.0
	definition.heavy_every = 6

	definition.normal_knockback = 55.0
	definition.heavy_knockback = 90.0
	definition.normal_stun = 0.12
	definition.heavy_stun = 0.22

	definition.visual_scale = 0.94
	definition.armor_color = Color("4f6250")
	definition.accent_color = Color("27372b")

	return definition