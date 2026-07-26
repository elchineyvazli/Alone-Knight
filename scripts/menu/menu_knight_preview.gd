extends Node2D

var phase: float = 0.0
var base_position: Vector2
var loadout: Dictionary


func _ready() -> void:
	base_position = position
	loadout = EquipmentAppearance.current_loadout()

	var redraw_callable := Callable(self, "_refresh")

	if not GameSave.is_connected(
		"equipment_changed",
		redraw_callable
	):
		GameSave.connect(
			"equipment_changed",
			redraw_callable
		)

	queue_redraw()


func _process(delta: float) -> void:
	phase += delta
	position = base_position + Vector2(
		0.0,
		sin(phase * 1.4) * 2.5
	)
	rotation = sin(phase * 0.7) * 0.012


func _draw() -> void:
	EquipmentKnightDrawer.draw(self, loadout)


func _refresh(
	_slot: StringName,
	_item_id: StringName
) -> void:
	loadout = EquipmentAppearance.current_loadout()
	queue_redraw()