class_name BloodSpawner
extends RefCounted

const MAXIMUM_EFFECTS: int = 38

static func spawn_hit(
	context: Node,
	position: Vector2,
	direction: Vector2,
	strength: float = 1.0
) -> void:
	_trim_old_effects(context)

	var effect := BloodEffect.new()
	context.get_tree().current_scene.add_child(effect)

	effect.global_position = position
	effect.configure(
		direction,
		int(9.0 + 7.0 * strength),
		150.0 + 75.0 * strength,
		4.8
	)

static func spawn_wound(
	context: Node,
	position: Vector2,
	direction: Vector2
) -> void:
	_trim_old_effects(context)

	var effect := BloodEffect.new()
	context.get_tree().current_scene.add_child(effect)

	effect.global_position = position
	effect.configure(
		direction,
		3,
		55.0,
		2.8
	)

static func _trim_old_effects(context: Node) -> void:
	var effects: Array[Node] = context.get_tree().get_nodes_in_group(
		"blood_effect"
	)

	if effects.size() < MAXIMUM_EFFECTS:
		return

	var remove_count: int = (
		effects.size() - MAXIMUM_EFFECTS + 1
	)

	for index: int in range(remove_count):
		if is_instance_valid(effects[index]):
			effects[index].queue_free()