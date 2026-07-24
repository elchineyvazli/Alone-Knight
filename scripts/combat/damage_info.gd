class_name DamageInfo
extends RefCounted

var amount: float
var direction: Vector2
var knockback: float
var causes_knockdown: bool
var source: Node
var stun_time: float

func _init(
	damage_amount: float,
	hit_direction: Vector2,
	knockback_force: float,
	knockdown: bool,
	source_node: Node = null,
	hit_stun_time: float = 0.18
) -> void:
	amount = damage_amount
	direction = hit_direction.normalized()
	knockback = knockback_force
	causes_knockdown = knockdown
	source = source_node
	stun_time = maxf(hit_stun_time, 0.0)
	