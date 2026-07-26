class_name EquipmentAppearance
extends RefCounted


static func current_loadout() -> Dictionary:
	return {
		EquipmentSlot.WEAPON: GameSave.equipped_id(EquipmentSlot.WEAPON),
		EquipmentSlot.SHIELD: GameSave.equipped_id(EquipmentSlot.SHIELD),
		EquipmentSlot.ARMOR: GameSave.equipped_id(EquipmentSlot.ARMOR),
		EquipmentSlot.HELMET: GameSave.equipped_id(EquipmentSlot.HELMET),
		EquipmentSlot.CAPE: GameSave.equipped_id(EquipmentSlot.CAPE)
	}


static func item_id(
	loadout: Dictionary,
	slot: StringName
) -> StringName:
	return StringName(
		loadout.get(
			slot,
			EquipmentSlot.default_item(slot)
		)
	)


static func weapon_profile(loadout: Dictionary) -> Dictionary:
	match item_id(loadout, EquipmentSlot.WEAPON):
		&"heavy_blade":
			return {
				"length": 72.0,
				"width": 13.0,
				"blade": Color("b8c2c6"),
				"edge": Color("f1f4f5"),
				"grip": Color("4b2e1c")
			}
		&"swift_saber":
			return {
				"length": 63.0,
				"width": 6.0,
				"blade": Color("d9edf4"),
				"edge": Color("ffffff"),
				"grip": Color("263a46")
			}
		_:
			return {
				"length": 61.0,
				"width": 9.0,
				"blade": Color("dce7eb"),
				"edge": Color("ffffff"),
				"grip": Color("57391f")
			}


static func shield_profile(loadout: Dictionary) -> Dictionary:
	match item_id(loadout, EquipmentSlot.SHIELD):
		&"tower_shield":
			return {
				"scale": Vector2(1.15, 1.35),
				"fill": Color("737f87"),
				"rim": Color("313b41")
			}
		&"duelist_buckler":
			return {
				"scale": Vector2(0.78, 0.78),
				"fill": Color("a16a2e"),
				"rim": Color("3b2918")
			}
		_:
			return {
				"scale": Vector2.ONE,
				"fill": Color("aeb9c1"),
				"rim": Color("394750")
			}


static func armor_profile(loadout: Dictionary) -> Dictionary:
	match item_id(loadout, EquipmentSlot.ARMOR):
		&"iron_armor":
			return {
				"base": Color("4c5961"),
				"plate": Color("8d989e"),
				"trim": Color("263038")
			}
		&"war_armor":
			return {
				"base": Color("2d3338"),
				"plate": Color("666e73"),
				"trim": Color("8b6a2b")
			}
		_:
			return {
				"base": Color("536675"),
				"plate": Color("8395a2"),
				"trim": Color("2c3942")
			}


static func helmet_profile(loadout: Dictionary) -> Dictionary:
	match item_id(loadout, EquipmentSlot.HELMET):
		&"iron_helm":
			return {
				"style": 1,
				"metal": Color("9da8ae"),
				"dark": Color("465159")
			}
		&"captain_helm":
			return {
				"style": 2,
				"metal": Color("7d878c"),
				"dark": Color("302f2b")
			}
		_:
			return {
				"style": 0,
				"metal": Color("aeb8bf"),
				"dark": Color("5a6872")
			}


static func cape_profile(loadout: Dictionary) -> Dictionary:
	match item_id(loadout, EquipmentSlot.CAPE):
		&"crimson_cape":
			return {
				"visible": true,
				"color": Color("8e2430"),
				"outline": Color("3b1117"),
				"length": 34.0
			}
		&"ash_cape":
			return {
				"visible": true,
				"color": Color("7c8585"),
				"outline": Color("313737"),
				"length": 39.0
			}
		_:
			return {
				"visible": false,
				"color": Color.TRANSPARENT,
				"outline": Color.TRANSPARENT,
				"length": 0.0
			}