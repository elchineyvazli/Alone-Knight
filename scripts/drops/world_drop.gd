class_name WorldDrop
extends Area2D

@onready var visual: WorldDropVisual = $Visual

var drop_kind: int = DropKind.HEALTH_POTION
var amount: float = 0.0

var age: float = 0.0
var lifetime: float = 14.0
var bob_phase: float = 0.0
var collected: bool = false


func configure(
	kind: int,
	reward_amount: float
) -> void:
	drop_kind = kind
	amount = reward_amount
	bob_phase = randf_range(0.0, TAU)


func _ready() -> void:
	add_to_group("world_drop")

	body_entered.connect(
		_on_body_entered
	)

	visual.configure(drop_kind)


func _process(delta: float) -> void:
	if collected:
		return

	age += delta
	bob_phase += delta * 3.4

	visual.position.y = sin(bob_phase) * 4.0
	visual.rotation = sin(bob_phase * 0.55) * 0.08

	if age >= lifetime - 3.0:
		var blink: float = (
			0.45
			+ absf(sin(age * 9.0)) * 0.55
		)

		visual.modulate.a = blink

	if age >= lifetime:
		queue_free()


func _on_body_entered(body: Node2D) -> void:
	if collected or not body.is_in_group("player"):
		return

	var receiver: Node = body.get_node_or_null(
		"PickupReceiver"
	)

	if receiver == null:
		return

	var accepted: bool = bool(
		receiver.call(
			"try_collect",
			drop_kind,
			amount
		)
	)

	if accepted:
		_collect()


func _collect() -> void:
	collected = true
	monitoring = false
	collision_mask = 0

	var tween: Tween = create_tween()

	tween.tween_property(
		self,
		"scale",
		Vector2.ONE * 1.35,
		0.08
	)

	tween.parallel().tween_property(
		self,
		"modulate:a",
		0.0,
		0.16
	)

	tween.chain().tween_callback(queue_free)