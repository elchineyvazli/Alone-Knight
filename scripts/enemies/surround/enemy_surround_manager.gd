class_name EnemySurroundManager
extends Node

const RING_CAPACITIES = [10, 16, 22, 28]

var first_radius: float = 88.0
var ring_gap: float = 58.0

var slot_by_actor: Dictionary = {}
var actor_by_slot: Dictionary = {}

func _ready() -> void:
	add_to_group("surround_manager")

func request_slot(actor: Node2D) -> int:
	var actor_id: int = actor.get_instance_id()

	if slot_by_actor.has(actor_id):
		return int(slot_by_actor[actor_id])

	for slot in range(total_slots()):
		if not actor_by_slot.has(slot):
			_assign(actor_id, slot)
			return slot

	return -1

func release_slot(actor: Node2D) -> void:
	if actor == null:
		return

	var actor_id: int = actor.get_instance_id()

	if not slot_by_actor.has(actor_id):
		return

	var slot: int = int(slot_by_actor[actor_id])

	slot_by_actor.erase(actor_id)
	actor_by_slot.erase(slot)

func try_promote(actor: Node2D, current_slot: int) -> int:
	if current_slot <= 0:
		return current_slot

	for slot in range(current_slot):
		if not actor_by_slot.has(slot):
			release_slot(actor)
			_assign(actor.get_instance_id(), slot)
			return slot

	return current_slot

func slot_position(slot: int, center: Vector2) -> Vector2:
	var details: Vector2i = _slot_details(slot)

	if details.x < 0:
		return center

	var ring: int = details.x
	var local_index: int = details.y
	var capacity: int = int(RING_CAPACITIES[ring])

	var angle: float = (
		TAU * float(local_index) / float(capacity)
		+ float(ring) * 0.17
	)

	var radius: float = first_radius + float(ring) * ring_gap

	return center + Vector2.from_angle(angle) * radius

func is_attack_slot(slot: int) -> bool:
	return (
		slot >= 0
		and slot < int(RING_CAPACITIES[0])
	)

func total_slots() -> int:
	var total: int = 0

	for capacity in RING_CAPACITIES:
		total += int(capacity)

	return total

func _assign(actor_id: int, slot: int) -> void:
	slot_by_actor[actor_id] = slot
	actor_by_slot[slot] = actor_id

func _slot_details(slot: int) -> Vector2i:
	var remaining: int = slot

	for ring in range(RING_CAPACITIES.size()):
		var capacity: int = int(RING_CAPACITIES[ring])

		if remaining < capacity:
			return Vector2i(ring, remaining)

		remaining -= capacity

	return Vector2i(-1, -1)