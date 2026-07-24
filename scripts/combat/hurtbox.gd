class_name Hurtbox
extends Area2D

var actor: Node2D
var health: Health
var active_layer: int = 8

func _ready() -> void:
	if collision_layer != 0:
		active_layer = collision_layer

func bind(
	owner_actor: Node2D,
	health_node: Health
) -> void:
	actor = owner_actor
	health = health_node

func configure_layer(layer_value: int) -> void:
	active_layer = layer_value
	collision_layer = layer_value
	collision_mask = 0
	monitoring = false
	monitorable = true

func receive_damage(info: DamageInfo) -> bool:
	if (
		actor != null
		and is_instance_valid(actor)
		and actor.has_method("receive_damage")
	):
		return bool(actor.call("receive_damage", info))

	if health == null:
		return false

	return health.apply_damage(info)

func set_active(active: bool) -> void:
	collision_layer = active_layer if active else 0
	monitorable = active