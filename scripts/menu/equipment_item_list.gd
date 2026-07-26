class_name EquipmentItemList
extends VBoxContainer

signal item_selected(item_id: StringName)

var current_slot: StringName = EquipmentSlot.WEAPON


func populate(slot: StringName) -> void:
	current_slot = slot
	_clear_items()

	for item: EquipmentItem in EquipmentCatalog.items_for(slot):
		var button := Button.new()
		button.custom_minimum_size = Vector2(0.0, 52.0)
		button.add_theme_font_size_override("font_size", 16)
		button.text = _button_text(item)
		button.pressed.connect(
			_on_item_pressed.bind(item.id)
		)
		add_child(button)


func _button_text(item: EquipmentItem) -> String:
	var equipped: bool = (
		GameSave.equipped_id(item.slot) == item.id
	)

	if GameSave.level < item.unlock_level:
		return "%s  —  LEVEL %d" % [
			item.display_name,
			item.unlock_level
		]

	if equipped:
		return "%s  ✓" % item.display_name

	return item.display_name


func _on_item_pressed(item_id: StringName) -> void:
	item_selected.emit(item_id)


func _clear_items() -> void:
	for child: Node in get_children():
		remove_child(child)
		child.queue_free()