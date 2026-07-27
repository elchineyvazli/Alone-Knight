class_name ProfileDossierReveal
extends RefCounted


static func play(
	header: Control,
	identity: Control,
	portrait: Control,
	records: Control,
	loadout: Control
) -> Tween:
	var header_position := header.position
	var identity_position := identity.position
	var portrait_position := portrait.position
	var portrait_scale := portrait.scale
	var records_position := records.position
	var loadout_position := loadout.position
	header.position += Vector2(0.0, -18.0)
	identity.position += Vector2(-28.0, 0.0)
	portrait.position += Vector2(0.0, 22.0)
	portrait.scale *= 0.93
	records.position += Vector2(28.0, 0.0)
	loadout.position += Vector2(28.0, 0.0)
	for node: Control in [header, identity, portrait, records, loadout]:
		node.modulate.a = 0.0
	var tween := header.create_tween().set_parallel(true)
	tween.set_trans(Tween.TRANS_QUINT)
	tween.set_ease(Tween.EASE_OUT)
	_tween_node(tween, header, header_position, 0.48, 0.02)
	_tween_node(tween, identity, identity_position, 0.62, 0.10)
	_tween_node(tween, portrait, portrait_position, 0.72, 0.16)
	tween.tween_property(
		portrait,
		"scale",
		portrait_scale,
		0.72
	).set_delay(0.16)
	_tween_node(tween, records, records_position, 0.62, 0.23)
	_tween_node(tween, loadout, loadout_position, 0.62, 0.30)
	return tween


static func _tween_node(
	tween: Tween,
	node: Control,
	target: Vector2,
	duration: float,
	delay: float
) -> void:
	tween.tween_property(node, "position", target, duration).set_delay(delay)
	tween.tween_property(node, "modulate:a", 1.0, duration * 0.72).set_delay(delay)
