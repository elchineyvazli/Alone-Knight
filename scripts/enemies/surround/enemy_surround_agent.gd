class_name EnemySurroundAgent
extends Node

var actor: CharacterBody2D
var manager: Node

var slot_index: int = -1
var promotion_timer: float = 0.0

func configure(owner_actor: CharacterBody2D) -> void:
	actor = owner_actor
	_find_manager()
	_request_slot()

func tick(delta: float) -> void:
	promotion_timer = maxf(
		0.0,
		promotion_timer - delta
	)

	if manager == null or not is_instance_valid(manager):
		_find_manager()
		_request_slot()
		return

	if slot_index < 0:
		_request_slot()
		return

	if promotion_timer <= 0.0:
		slot_index = int(
			manager.call(
				"try_promote",
				actor,
				slot_index
			)
		)

		promotion_timer = 0.30

func goal_position(player_position: Vector2) -> Vector2:
	if manager == null or slot_index < 0:
		return player_position

	return manager.call(
		"slot_position",
		slot_index,
		player_position
	) as Vector2

func can_attack() -> bool:
	if manager == null:
		return true

	return bool(
		manager.call(
			"is_attack_slot",
			slot_index
		)
	)

func _find_manager() -> void:
	manager = get_tree().get_first_node_in_group(
		"surround_manager"
	)

func _request_slot() -> void:
	if manager == null or actor == null:
		return

	slot_index = int(
		manager.call(
			"request_slot",
			actor
		)
	)

func _exit_tree() -> void:
	if (
		manager != null
		and is_instance_valid(manager)
		and actor != null
	):
		manager.call("release_slot", actor)