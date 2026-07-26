class_name EquipmentItem
extends RefCounted

var id: StringName
var slot: StringName
var display_name: String
var unlock_level: int
var description: String
var modifiers: Dictionary


func _init(
	item_id: StringName,
	item_slot: StringName,
	item_name: String,
	level_required: int,
	item_description: String,
	item_modifiers: Dictionary = {}
) -> void:
	id = item_id
	slot = item_slot
	display_name = item_name
	unlock_level = level_required
	description = item_description
	modifiers = item_modifiers.duplicate(true)