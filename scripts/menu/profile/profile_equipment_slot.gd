class_name ProfileEquipmentSlot
extends Control

@export var slot: StringName = EquipmentSlot.WEAPON

var item_name := "UNKNOWN"
var item_code := "UNASSIGNED"
var accent := Color(0.72, 0.78, 0.81, 1.0)


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE


func set_item(item: EquipmentItem, loadout: Dictionary) -> void:
	if item == null:
		item_name = "UNKNOWN"
		item_code = "UNASSIGNED"
	else:
		item_name = item.display_name.to_upper()
		item_code = String(item.id).to_upper()
	accent = _accent_for(loadout)
	queue_redraw()


func _draw() -> void:
	var rect := Rect2(Vector2.ZERO, size)
	draw_rect(rect, Color(0.018, 0.026, 0.032, 0.96), true)
	draw_rect(rect, Color(0.27, 0.33, 0.36, 0.56), false, 1.0)
	draw_rect(Rect2(0.0, 0.0, 3.0, size.y), accent, true)
	ProfileEquipmentIcon.draw(self, slot, Vector2(24.0, size.y * 0.5), accent)
	var font := ThemeDB.fallback_font
	draw_string(
		font, Vector2(44.0, 17.0), _slot_title(),
		HORIZONTAL_ALIGNMENT_LEFT, size.x - 50.0, 8,
		Color(0.51, 0.59, 0.62, 1.0)
	)
	draw_string(
		font, Vector2(44.0, 34.0), item_name,
		HORIZONTAL_ALIGNMENT_LEFT, size.x - 50.0, 10,
		Color(0.91, 0.94, 0.95, 1.0)
	)
	if size.y >= 48.0:
		draw_string(
			font, Vector2(44.0, size.y - 7.0), item_code,
			HORIZONTAL_ALIGNMENT_LEFT, size.x - 50.0, 7,
			Color(0.43, 0.49, 0.52, 1.0)
		)


func _slot_title() -> String:
	return String(slot).to_upper() + " / EQUIPPED"


func _accent_for(loadout: Dictionary) -> Color:
	match slot:
		EquipmentSlot.WEAPON:
			return EquipmentAppearance.weapon_profile(loadout)["blade"]
		EquipmentSlot.SHIELD:
			return EquipmentAppearance.shield_profile(loadout)["fill"]
		EquipmentSlot.ARMOR:
			return EquipmentAppearance.armor_profile(loadout)["plate"]
		EquipmentSlot.HELMET:
			return EquipmentAppearance.helmet_profile(loadout)["metal"]
		EquipmentSlot.CAPE:
			var color: Color = EquipmentAppearance.cape_profile(loadout)["color"]
			return color if color.a > 0.0 else Color(0.50, 0.56, 0.58, 1.0)
		_:
			return Color(0.72, 0.78, 0.81, 1.0)
            