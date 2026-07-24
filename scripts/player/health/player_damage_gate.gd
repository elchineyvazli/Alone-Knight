class_name PlayerDamageGate
extends RefCounted

var remaining: float = 0.0

func tick(delta: float) -> void:
	remaining = maxf(0.0, remaining - delta)

func allows_damage() -> bool:
	return remaining <= 0.0

func arm(duration: float) -> void:
	remaining = maxf(duration, 0.0)

func clear() -> void:
	remaining = 0.0