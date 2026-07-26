class_name EquipmentCatalog
extends RefCounted


static func items_for(slot: StringName) -> Array[EquipmentItem]:
	match slot:
		EquipmentSlot.WEAPON:
			return _weapons()
		EquipmentSlot.SHIELD:
			return _shields()
		EquipmentSlot.ARMOR:
			return _armors()
		EquipmentSlot.HELMET:
			return _helmets()
		EquipmentSlot.CAPE:
			return _capes()
		_:
			return []


static func find(item_id: StringName) -> EquipmentItem:
	for slot: StringName in EquipmentSlot.all():
		for item: EquipmentItem in items_for(slot):
			if item.id == item_id:
				return item

	return null


static func _weapons() -> Array[EquipmentItem]:
	return [
		EquipmentItem.new(
			&"knight_sword",
			EquipmentSlot.WEAPON,
			"Knight Sword",
			1,
			"Balanced blade. No penalties."
		),
		EquipmentItem.new(
			&"heavy_blade",
			EquipmentSlot.WEAPON,
			"Heavy Blade",
			4,
			"+30% damage, slower attacks, slightly slower movement.",
			{"damage_mul": 1.30, "attack_time_mul": 1.18, "move_add": -8.0}
		),
		EquipmentItem.new(
			&"swift_saber",
			EquipmentSlot.WEAPON,
			"Swift Saber",
			7,
			"Faster attacks and movement, but lower damage.",
			{"damage_mul": 0.82, "attack_time_mul": 0.78, "move_add": 15.0}
		)
	]


static func _shields() -> Array[EquipmentItem]:
	return [
		EquipmentItem.new(
			&"round_shield",
			EquipmentSlot.SHIELD,
			"Round Shield",
			1,
			"Reliable guard with a balanced Shield Bash."
		),
		EquipmentItem.new(
			&"tower_shield",
			EquipmentSlot.SHIELD,
			"Tower Shield",
			5,
			"Stronger guard and bash force, but slower while guarding.",
			{"guard_reduction": 0.94, "guard_move": 0.42, "bash_add": 80.0}
		),
		EquipmentItem.new(
			&"duelist_buckler",
			EquipmentSlot.SHIELD,
			"Duelist Buckler",
			8,
			"Weaker guard, faster movement and more frequent Shield Bash.",
			{"guard_reduction": 0.82, "guard_move": 0.75, "bash_chance": 0.48}
		)
	]


static func _armors() -> Array[EquipmentItem]:
	return [
		EquipmentItem.new(
			&"scout_armor",
			EquipmentSlot.ARMOR,
			"Scout Armor",
			1,
			"Light protection with full mobility."
		),
		EquipmentItem.new(
			&"iron_armor",
			EquipmentSlot.ARMOR,
			"Iron Armor",
			3,
			"+25 maximum health, -18 movement speed.",
			{"health_add": 25.0, "move_add": -18.0}
		),
		EquipmentItem.new(
			&"war_armor",
			EquipmentSlot.ARMOR,
			"War Armor",
			9,
			"+50 health and extra protection, but much slower.",
			{"health_add": 50.0, "move_add": -35.0, "enemy_damage_mul": 0.85}
		)
	]


static func _helmets() -> Array[EquipmentItem]:
	return [
		EquipmentItem.new(
			&"open_helm",
			EquipmentSlot.HELMET,
			"Open Helm",
			1,
			"Clear vision and no stat changes."
		),
		EquipmentItem.new(
			&"iron_helm",
			EquipmentSlot.HELMET,
			"Iron Helm",
			2,
			"+8 maximum health.",
			{"health_add": 8.0}
		),
		EquipmentItem.new(
			&"captain_helm",
			EquipmentSlot.HELMET,
			"Captain Helm",
			10,
			"+15 health and a smaller Berserk meter.",
			{"health_add": 15.0, "berserk_max_add": -10.0}
		)
	]


static func _capes() -> Array[EquipmentItem]:
	return [
		EquipmentItem.new(
			&"no_cape",
			EquipmentSlot.CAPE,
			"No Cape",
			1,
			"A clean silhouette with nothing to catch the wind."
		),
		EquipmentItem.new(
			&"crimson_cape",
			EquipmentSlot.CAPE,
			"Crimson Cape",
			3,
			"A deep red cape marked by long campaigns."
		),
		EquipmentItem.new(
			&"ash_cape",
			EquipmentSlot.CAPE,
			"Ash Cape",
			6,
			"A pale, weathered cape from a forgotten battlefield."
		)
	]