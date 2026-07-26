class_name DropReward
extends RefCounted

var kind: int
var amount: float


func _init(
	reward_kind: int,
	reward_amount: float
) -> void:
	kind = reward_kind
	amount = reward_amount