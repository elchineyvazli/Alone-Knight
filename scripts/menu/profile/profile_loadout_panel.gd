class_name ProfileLoadoutPanel
extends Control

@onready var weapon: ProfileEquipmentSlot = $Weapon
@onready var shield: ProfileEquipmentSlot = $Shield
@onready var armor: ProfileEquipmentSlot = $Armor
@onready var helmet: ProfileEquipmentSlot = $Helmet
@onready var cape: ProfileEquipmentSlot = $Cape


func refresh() -> void:
	var loadout := EquipmentAppearance.current_loadout()
	_set_slot(weapon, EquipmentSlot.WEAPON, loadout)
	_set_slot(shield, EquipmentSlot.SHIELD, loadout)
	_set_slot(armor, EquipmentSlot.ARMOR, loadout)
	_set_slot(helmet, EquipmentSlot.HELMET, loadout)
	_set_slot(cape, EquipmentSlot.CAPE, loadout)


func _set_slot(
	view: ProfileEquipmentSlot,
	slot: StringName,
	loadout: Dictionary
) -> void:
	var item := EquipmentCatalog.find(GameSave.equipped_id(slot))
	view.set_item(item, loadout)
