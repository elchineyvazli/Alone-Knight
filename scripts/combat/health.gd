class_name Health
extends Node

signal changed(current_value: float, maximum_value: float)
signal damaged(info: DamageInfo)
signal healed(amount: float)
signal depleted(info: DamageInfo)

@export var maximum: float = 120.0

var current: float = 0.0


func _ready() -> void:
	current = maximum
	changed.emit(current, maximum)


func apply_damage(info: DamageInfo) -> bool:
	if current <= 0.0:
		return false

	current = maxf(
		0.0,
		current - info.amount
	)

	damaged.emit(info)
	changed.emit(current, maximum)

	if is_zero_approx(current):
		depleted.emit(info)

	return true


func heal(amount: float) -> float:
	if amount <= 0.0:
		return 0.0

	if current <= 0.0:
		return 0.0

	if is_full():
		return 0.0

	var previous: float = current

	current = minf(
		current + amount,
		maximum
	)

	var restored: float = current - previous

	healed.emit(restored)
	changed.emit(current, maximum)

	return restored


func reset() -> void:
	current = maximum
	changed.emit(current, maximum)


func is_full() -> bool:
	return current >= maximum


func ratio() -> float:
	if maximum <= 0.0:
		return 0.0

	return clampf(
		current / maximum,
		0.0,
		1.0
	)