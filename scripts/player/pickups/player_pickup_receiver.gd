class_name PlayerPickupReceiver
extends Node

var player: CharacterBody2D
var health: Node
var berserk_meter: BerserkMeter


func configure(
	owner_player: CharacterBody2D,
	defense: PlayerDefense,
	meter: BerserkMeter
) -> void:
	player = owner_player
	health = defense.get("health") as Node
	berserk_meter = meter


func try_collect(
	drop_kind: int,
	amount: float
) -> bool:
	match drop_kind:
		DropKind.HEALTH_POTION:
			return _collect_health(amount)

		DropKind.BERSERK_SHARD:
			return _collect_berserk(amount)

		_:
			return false


func _collect_health(amount: float) -> bool:
	if health == null:
		return false

	var restored: float = float(
		health.call("heal", amount)
	)

	return restored > 0.0


func _collect_berserk(amount: float) -> bool:
	if berserk_meter == null:
		return false

	if berserk_meter.is_ready():
		return false

	berserk_meter.add_energy(amount)
	return true