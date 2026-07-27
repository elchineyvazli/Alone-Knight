class_name MenuResponsiveLayout
extends RefCounted

var root: Control
var navigation: Control
var stats: Control
var showcase: MenuCharacterShowcase
var world_line: Label
var version: Label


func configure(
	root_node: Control,
	navigation_node: Control,
	stats_node: Control,
	showcase_node: MenuCharacterShowcase,
	world_line_node: Label,
	version_node: Label
) -> void:
	root = root_node
	navigation = navigation_node
	stats = stats_node
	showcase = showcase_node
	world_line = world_line_node
	version = version_node
	root.resized.connect(_apply)
	_apply()


func _apply() -> void:
	if root.size.x <= 0.0 or root.size.y <= 0.0:
		return
	var profile := MenuLayoutProfile.build(root.size)
	_layout_navigation(profile)
	_layout_stats(profile)
	_layout_footer(profile)
	showcase.apply_layout(profile)


func _layout_navigation(profile: Dictionary) -> void:
	var scale_value := float(profile["nav_scale"])
	navigation.pivot_offset = Vector2.ZERO
	navigation.scale = Vector2.ONE * scale_value
	navigation.position = Vector2(
		float(profile["margin"]) - 34.0 * scale_value,
		maxf((root.size.y - 720.0 * scale_value) * 0.5, 0.0)
	)


func _layout_stats(profile: Dictionary) -> void:
	stats.visible = not bool(profile["compact"])
	if not stats.visible:
		return
	var scale_value := float(profile["stats_scale"])
	stats.pivot_offset = Vector2(root.size.x, 0.0)
	stats.scale = Vector2.ONE * scale_value
	stats.position = Vector2(
		28.0 * scale_value - float(profile["margin"]),
		maxf((root.size.y - 720.0 * scale_value) * 0.5, 0.0)
	)


func _layout_footer(profile: Dictionary) -> void:
	var compact := bool(profile["compact"])
	var footer_scale := 0.82 if compact else 1.0
	world_line.set_anchors_preset(Control.PRESET_TOP_LEFT)
	world_line.scale = Vector2.ONE * footer_scale
	world_line.position = Vector2(
		(root.size.x - 620.0 * footer_scale) * 0.5,
		root.size.y - 63.0 * footer_scale
	)
	world_line.size = Vector2(620.0, 32.0)
	version.visible = not compact