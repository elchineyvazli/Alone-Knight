class_name PlayerProgression
extends Node

signal changed(
	level_value: int,
	xp_value: int,
	required_value: int
)

signal leveled_up(new_level: int)

var level: int = 1
var current_xp: int = 0
var maximum_level: int = XpCurve.MAXIMUM_LEVEL


func _ready() -> void:
	add_to_group(
		"player_progression"
	)

	_load_saved_progression()

	call_deferred(
		"_emit_changed"
	)


func add_xp(amount: int) -> void:
	if amount <= 0 or is_max_level():
		return

	current_xp += amount

	while not is_max_level():
		var required: int = required_for_next()

		if current_xp < required:
			break

		current_xp -= required
		level += 1

		leveled_up.emit(level)

	if is_max_level():
		current_xp = 0

	_persist_progression()
	_emit_changed()


func required_for_next() -> int:
	if is_max_level():
		return 0

	return XpCurve.required_for(level)


func xp_ratio() -> float:
	if is_max_level():
		return 1.0

	var required: int = required_for_next()

	if required <= 0:
		return 0.0

	return clampf(
		float(current_xp)
		/ float(required),
		0.0,
		1.0
	)


func total_xp_earned() -> int:
	var total: int = 0

	for completed_level: int in range(
		1,
		level
	):
		total += XpCurve.required_for(
			completed_level
		)

	total += current_xp
	return total


func is_max_level() -> bool:
	return level >= maximum_level


func reset_progression() -> void:
	level = 1
	current_xp = 0

	_persist_progression()
	_emit_changed()


func _load_saved_progression() -> void:
	var saved_level: int = int(
		GameSave.level
	)

	var saved_xp: int = int(
		GameSave.current_xp
	)

	level = clampi(
		saved_level,
		1,
		maximum_level
	)

	current_xp = maxi(
		saved_xp,
		0
	)

	_normalize_loaded_progression()

	if (
		level != saved_level
		or current_xp != saved_xp
	):
		_persist_progression()


func _normalize_loaded_progression() -> void:
	while not is_max_level():
		var required: int = required_for_next()

		if current_xp < required:
			break

		current_xp -= required
		level += 1

	if is_max_level():
		current_xp = 0


func _persist_progression() -> void:
	GameSave.update_progression(
		level,
		current_xp
	)


func _emit_changed() -> void:
	changed.emit(
		level,
		current_xp,
		required_for_next()
	)