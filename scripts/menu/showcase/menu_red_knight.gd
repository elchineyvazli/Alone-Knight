class_name MenuRedKnight
extends Node2D

var yaw: float = 0.0
var phase: float = 0.0
var reaction: float = 0.0
var reaction_tween: Tween
var loadout: Dictionary


func _ready() -> void:
	loadout = EquipmentAppearance.current_loadout()

	var refresh_callable := Callable(
		self,
		"_refresh_loadout"
	)

	if not GameSave.is_connected(
		"equipment_changed",
		refresh_callable
	):
		GameSave.connect(
			"equipment_changed",
			refresh_callable
		)

	queue_redraw()


func _process(delta: float) -> void:
	phase += delta
	queue_redraw()


func set_yaw(value: float) -> void:
	yaw = clampf(value, -1.0, 1.0)
	queue_redraw()


func react() -> void:
	if (
		reaction_tween != null
		and reaction_tween.is_valid()
	):
		reaction_tween.kill()

	reaction = 0.0
	reaction_tween = create_tween()
	reaction_tween.set_trans(
		Tween.TRANS_BACK
	)
	reaction_tween.set_ease(
		Tween.EASE_OUT
	)

	reaction_tween.tween_property(
		self,
		"reaction",
		1.0,
		0.14
	)

	reaction_tween.tween_property(
		self,
		"reaction",
		0.0,
		0.32
	)


func _draw() -> void:
	MenuRedKnightRenderer.draw(
		self,
		yaw,
		phase,
		reaction,
		loadout
	)


func _refresh_loadout(
	_slot: StringName,
	_item_id: StringName
) -> void:
	loadout = EquipmentAppearance.current_loadout()
	queue_redraw()