class_name EquipmentSlot
extends RefCounted

const WEAPON: StringName = &"weapon"
const SHIELD: StringName = &"shield"
const ARMOR: StringName = &"armor"
const HELMET: StringName = &"helmet"
const CAPE: StringName = &"cape"


static func all() -> Array[StringName]:
	return [
		WEAPON,
		SHIELD,
		ARMOR,
		HELMET,
		CAPE
	]


static func display_name(slot: StringName) -> String:
	match slot:
		WEAPON:
			return "WEAPON"
		SHIELD:
			return "SHIELD"
		ARMOR:
			return "ARMOR"
		HELMET:
			return "HELMET"
		CAPE:
			return "CAPE"
		_:
			return "EQUIPMENT"


static func default_item(slot: StringName) -> StringName:
	match slot:
		WEAPON:
			return &"knight_sword"
		SHIELD:
			return &"round_shield"
		ARMOR:
			return &"scout_armor"
		HELMET:
			return &"open_helm"
		CAPE:
			return &"no_cape"
		_:
			return &""