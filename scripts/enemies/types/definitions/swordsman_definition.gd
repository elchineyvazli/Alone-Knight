class_name SwordsmanDefinition
extends RefCounted

static func build() -> EnemyDefinition:
	var definition := EnemyDefinition.new()

	definition.kind = EnemyKind.SWORDSMAN
	definition.display_name = "Swordsman"

	definition.maximum_health = 120.0
	definition.move_speed = 120.0

	definition.attack_start_distance = 92.0
	definition.attack_range = 112.0
	definition.attack_width = 62.0
	definition.preferred_distance = 88.0

	definition.windup_time = 0.52
	definition.recovery_time = 0.65

	definition.normal_damage = 20.0
	definition.heavy_damage = 30.0
	definition.heavy_every = 4

	definition.armor_color = Color("8e9aa3")
	definition.accent_color = Color("46545b")

	return definition