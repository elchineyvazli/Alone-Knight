class_name SpearmanDefinition
extends RefCounted

static func build() -> EnemyDefinition:
	var definition := EnemyDefinition.new()

	definition.kind = EnemyKind.SPEARMAN
	definition.display_name = "Spearman"

	definition.maximum_health = 105.0
	definition.move_speed = 108.0

	definition.attack_start_distance = 150.0
	definition.attack_range = 175.0
	definition.attack_width = 52.0
	definition.preferred_distance = 140.0
	definition.retreat_distance = 82.0

	definition.windup_time = 0.72
	definition.commit_progress = 0.38
	definition.hit_progress = 0.78
	definition.recovery_time = 0.86

	definition.normal_damage = 18.0
	definition.heavy_damage = 27.0
	definition.heavy_every = 5

	definition.normal_knockback = 155.0
	definition.heavy_knockback = 300.0

	definition.armor_color = Color("74866a")
	definition.accent_color = Color("b5a467")

	return definition