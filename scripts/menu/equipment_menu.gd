extends Control

const MAIN_MENU_SCENE := "res://scenes/main_menu.tscn"

@onready var item_list: EquipmentItemList = (
	$InventoryPanel/Scroll/Items as EquipmentItemList
)
@onready var preview: EquipmentPreview = (
	$PreviewPanel/Preview as EquipmentPreview
)
@onready var item_name: Label = $DetailsPanel/ItemName
@onready var item_state: Label = $DetailsPanel/State
@onready var description: Label = $DetailsPanel/Description
@onready var equip_button: Button = $DetailsPanel/Equip
@onready var equipped_summary: Label = $DetailsPanel/EquippedSummary
@onready var back_button: Button = $Back

var current_slot: StringName = EquipmentSlot.WEAPON
var selected_item: EquipmentItem


func _ready() -> void:
	back_button.pressed.connect(_on_back_pressed)
	equip_button.pressed.connect(_on_equip_pressed)
	item_list.item_selected.connect(_on_item_selected)

	_bind_slot_button($SlotBar/Weapon, EquipmentSlot.WEAPON)
	_bind_slot_button($SlotBar/Shield, EquipmentSlot.SHIELD)
	_bind_slot_button($SlotBar/Armor, EquipmentSlot.ARMOR)
	_bind_slot_button($SlotBar/Helmet, EquipmentSlot.HELMET)
	_bind_slot_button($SlotBar/Cape, EquipmentSlot.CAPE)

	var refresh_callable := Callable(self, "_on_save_changed")

	if not GameSave.is_connected(
		"save_changed",
		refresh_callable
	):
		GameSave.connect(
			"save_changed",
			refresh_callable
		)

	_select_slot(EquipmentSlot.WEAPON)


func _bind_slot_button(
	button: Button,
	slot: StringName
) -> void:
	button.pressed.connect(_select_slot.bind(slot))


func _select_slot(slot: StringName) -> void:
	current_slot = slot
	item_list.populate(slot)

	var equipped: StringName = GameSave.equipped_id(slot)
	_select_item(equipped)


func _on_item_selected(item_id: StringName) -> void:
	_select_item(item_id)


func _select_item(item_id: StringName) -> void:
	selected_item = EquipmentCatalog.find(item_id)

	if selected_item == null:
		return

	preview.show_item(
		selected_item.slot,
		selected_item.id
	)
	_refresh_details()


func _refresh_details() -> void:
	if selected_item == null:
		return

	var unlocked: bool = (
		GameSave.level >= selected_item.unlock_level
	)
	var equipped: bool = (
		GameSave.equipped_id(selected_item.slot)
		== selected_item.id
	)

	item_name.text = selected_item.display_name
	description.text = selected_item.description

	if not unlocked:
		item_state.text = (
			"LOCKED — REACH LEVEL %d"
			% selected_item.unlock_level
		)
		equip_button.text = "LOCKED"
		equip_button.disabled = true
	elif equipped:
		item_state.text = "CURRENTLY EQUIPPED"
		equip_button.text = "EQUIPPED"
		equip_button.disabled = true
	else:
		item_state.text = "AVAILABLE"
		equip_button.text = "EQUIP"
		equip_button.disabled = false

	_refresh_summary()


func _refresh_summary() -> void:
	var lines: Array[String] = []

	for slot: StringName in EquipmentSlot.all():
		var item: EquipmentItem = EquipmentCatalog.find(
			GameSave.equipped_id(slot)
		)

		if item != null:
			lines.append(
				"%s: %s" % [
					EquipmentSlot.display_name(slot),
					item.display_name
				]
			)

	equipped_summary.text = "\n".join(lines)


func _on_equip_pressed() -> void:
	if selected_item == null:
		return

	if GameSave.equip_item(
		selected_item.slot,
		selected_item.id
	):
		item_list.populate(current_slot)
		preview.show_equipped()
		_refresh_details()


func _on_save_changed() -> void:
	item_list.populate(current_slot)
	_refresh_details()


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file(MAIN_MENU_SCENE)