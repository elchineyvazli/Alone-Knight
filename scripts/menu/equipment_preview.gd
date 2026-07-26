class_name EquipmentPreview
extends Node2D

var loadout: Dictionary
var base_position: Vector2
var phase: float = 0.0


func _ready() -> void:
	base_position = position
	loadout = EquipmentAppearance.current_loadout()
	queue_redraw()


func _process(delta: float) -> void:
	phase += delta
	position = base_position + Vector2(
		0.0,
		sin(phase * 1.5) * 2.0
	)


func show_item(
	slot: StringName,
	item_id: StringName
) -> void:
	loadout = EquipmentAppearance.current_loadout()
	loadout[slot] = item_id
	queue_redraw()


func show_equipped() -> void:
	loadout = EquipmentAppearance.current_loadout()
	queue_redraw()


func _draw() -> void:
	EquipmentKnightDrawer.draw(self, loadout)