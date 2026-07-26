class_name BerserkMeter
extends Node

signal changed(
	current_value: float,
	maximum_value: float,
	is_ready: bool
)

var maximum: float = 100.0
var current: float = 0.0


func configure(maximum_value: float) -> void:
	maximum = maxf(maximum_value, 1.0)
	current = clampf(current, 0.0, maximum)
	_emit_changed()


func add_energy(amount: float) -> void:
	if amount <= 0.0 or is_ready():
		return

	current = minf(current + amount, maximum)
	_emit_changed()


func try_consume() -> bool:
	if not is_ready():
		return false

	current = 0.0
	_emit_changed()
	return true


func reset() -> void:
	if is_zero_approx(current):
		return

	current = 0.0
	_emit_changed()


func is_ready() -> bool:
	return current >= maximum


func ratio() -> float:
	return clampf(current / maximum, 0.0, 1.0)


func _emit_changed() -> void:
	changed.emit(
		current,
		maximum,
		is_ready()
	)