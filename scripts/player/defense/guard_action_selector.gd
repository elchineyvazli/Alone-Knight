class_name GuardActionSelector
extends RefCounted

const HOLD_GUARD: int = 0
const SHIELD_BASH: int = 1

var random := RandomNumberGenerator.new()

func _init() -> void:
	random.randomize()

func choose(bash_chance: float) -> int:
	var chance: float = clampf(
		bash_chance,
		0.0,
		1.0
	)

	if random.randf() < chance:
		return SHIELD_BASH

	return HOLD_GUARD