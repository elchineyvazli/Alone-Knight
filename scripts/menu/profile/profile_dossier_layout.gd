class_name ProfileDossierLayout
extends RefCounted

var root: Control
var header: Control
var identity: Control
var portrait: Control
var records: Control
var loadout: Control


func configure(
	root_node: Control,
	header_node: Control,
	identity_node: Control,
	portrait_node: Control,
	records_node: Control,
	loadout_node: Control
) -> void:
	root = root_node
	header = header_node
	identity = identity_node
	portrait = portrait_node
	records = records_node
	loadout = loadout_node
	root.resized.connect(_apply)
	call_deferred("_apply")


func _apply() -> void:
	if root.size.x <= 0.0 or root.size.y <= 0.0:
		return
	var safe_rect := ProfileSafeArea.resolve(root.size)
	var profile := ProfileLayoutProfile.build(root.size, safe_rect)
	var scale_value := float(profile["scale"])
	_place(
		header,
		profile["header_position"],
		float(profile["header_scale"])
	)
	_place(identity, profile["identity_position"], scale_value)
	_place(portrait, profile["portrait_position"], scale_value)
	_place(records, profile["records_position"], scale_value)
	_place(loadout, profile["loadout_position"], scale_value)


func _place(node: Control, target: Vector2, scale_value: float) -> void:
	node.set_anchors_preset(Control.PRESET_TOP_LEFT)
	node.position = target
	node.pivot_offset = Vector2.ZERO
	node.scale = Vector2.ONE * scale_value
	