class_name MenuCharacterLayout
extends RefCounted

var root: Control
var knight: Node2D
var pedestal: MenuShowcasePedestal
var aura: MenuCharacterAura
var input_surface: Control
var caption: Label
var hint: Label
var left_turn: Button
var right_turn: Button


func configure(
	root_node: Control, knight_node: Node2D,
	pedestal_node: MenuShowcasePedestal, aura_node: MenuCharacterAura,
	input_node: Control, caption_node: Label, hint_node: Label,
	left_node: Button, right_node: Button
) -> void:
	root = root_node
	knight = knight_node
	pedestal = pedestal_node
	aura = aura_node
	input_surface = input_node
	caption = caption_node
	hint = hint_node
	left_turn = left_node
	right_turn = right_node
	var controls: Array[Control] = [
		input_surface, caption, hint, left_turn, right_turn
	]
	for node: Control in controls:
		node.set_anchors_preset(Control.PRESET_TOP_LEFT)


func apply(profile: Dictionary) -> void:
	var scale_value := float(profile["ui_scale"])
	var center_x := float(profile["center_x"])
	var center_y := root.size.y * 0.54
	knight.position = Vector2(center_x, center_y)
	knight.scale = Vector2.ONE * 2.28 * scale_value
	pedestal.set_focus_x(center_x)
	pedestal.set_display_scale(scale_value)
	aura.set_focus_x(center_x)
	aura.set_display_scale(scale_value)
	_place_label(caption, center_x, root.size.y * 0.08, 420.0, scale_value)
	_place_label(hint, center_x, center_y + 215.0 * scale_value, 440.0, scale_value)
	input_surface.position = Vector2(
		center_x - 260.0 * scale_value, root.size.y * 0.07
	)
	input_surface.size = Vector2(520.0 * scale_value, root.size.y * 0.84)
	_place_turn(left_turn, center_x - 280.0 * scale_value, center_y, scale_value)
	_place_turn(right_turn, center_x + 224.0 * scale_value, center_y, scale_value)


func _place_label(
	node: Label, center_x: float, y: float,
	width: float, scale_value: float
) -> void:
	node.position = Vector2(center_x - width * scale_value * 0.5, y)
	node.size = Vector2(width, 30.0)
	node.scale = Vector2.ONE * scale_value


func _place_turn(
	node: Button, x: float, center_y: float, scale_value: float
) -> void:
	node.position = Vector2(x, center_y - 60.0 * scale_value)
	node.size = Vector2(56.0, 120.0)
	node.scale = Vector2.ONE * scale_value