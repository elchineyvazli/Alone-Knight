class_name EquipmentStatApplier
extends RefCounted


static func apply(stats: PlayerStats) -> void:
	for slot: StringName in EquipmentSlot.all():
		var item: EquipmentItem = EquipmentCatalog.find(
			GameSave.equipped_id(slot)
		)

		if item != null:
			_apply_modifiers(stats, item.modifiers)

	_normalize(stats)


static func _apply_modifiers(
	stats: PlayerStats,
	modifiers: Dictionary
) -> void:
	for key: String in modifiers:
		var value: float = float(modifiers[key])

		match key:
			"damage_mul":
				stats.weapon_damage *= value
			"attack_time_mul":
				stats.attack_time *= value
			"move_add":
				stats.move_speed += value
			"health_add":
				stats.maximum_health += value
			"enemy_damage_mul":
				stats.enemy_damage_multiplier *= value
			"guard_reduction":
				stats.guard_damage_reduction = value
			"guard_move":
				stats.guard_move_multiplier = value
			"bash_chance":
				stats.shield_bash_chance = value
			"bash_add":
				stats.shield_bash_knockback += value
			"berserk_max_add":
				stats.berserk_meter_maximum += value


static func _normalize(stats: PlayerStats) -> void:
	stats.maximum_health = maxf(stats.maximum_health, 1.0)
	stats.move_speed = maxf(stats.move_speed, 80.0)
	stats.weapon_damage = maxf(stats.weapon_damage, 1.0)
	stats.attack_time = maxf(stats.attack_time, 0.12)
	stats.berserk_meter_maximum = maxf(
		stats.berserk_meter_maximum,
		25.0
	)