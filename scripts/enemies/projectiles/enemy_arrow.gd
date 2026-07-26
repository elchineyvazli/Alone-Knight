class_name EnemyArrow
extends Node2D

const HIT_MASK: int = 8 | 16

var shooter: Node2D
var velocity: Vector2 = Vector2.ZERO

var damage: float = 0.0
var knockback: float = 0.0
var stun_time: float = 0.0
var knockdown: bool = false

var excluded_rid: RID
var lifetime: float = 2.6

func configure(
	owner_actor: Node2D,
	direction: Vector2,
	speed: float,
	info: DamageInfo
) -> void:
	shooter = owner_actor
	velocity = direction.normalized() * speed

	damage = info.amount
	knockback = info.knockback
	stun_time = info.stun_time
	knockdown = info.causes_knockdown

	rotation = velocity.angle()
	z_index = 5

	var hurtbox := shooter.get_node_or_null(
		"Hurtbox"
	) as Area2D

	if hurtbox != null:
		excluded_rid = hurtbox.get_rid()

	queue_redraw()

func _physics_process(delta: float) -> void:
	var destination: Vector2 = (
		global_position + velocity * delta
	)

	var query := PhysicsRayQueryParameters2D.create(
		global_position,
		destination,
		HIT_MASK
	)

	query.collide_with_areas = true
	query.collide_with_bodies = false

	if excluded_rid.is_valid():
		var excluded: Array[RID] = [excluded_rid]
		query.exclude = excluded

	var result: Dictionary = (
		get_world_2d()
		.direct_space_state
		.intersect_ray(query)
	)

	if not result.is_empty():
		_hit(result)
		return

	global_position = destination
	lifetime -= delta

	if lifetime <= 0.0:
		queue_free()

func _hit(result: Dictionary) -> void:
	var collider: Variant = result.get("collider")

	if collider is Hurtbox:
		var hurtbox := collider as Hurtbox

		if hurtbox.actor != shooter:
			var info := DamageInfo.new(
				damage,
				velocity.normalized(),
				knockback,
				knockdown,
				self,
				stun_time
			)

			hurtbox.receive_damage(info)

	queue_free()

func _draw() -> void:
	draw_line(
		Vector2(-13.0, 0.0),
		Vector2(10.0, 0.0),
		Color("b08955"),
		3.0,
		true
	)

	draw_colored_polygon(
		PackedVector2Array([
			Vector2(10.0, -4.0),
			Vector2(18.0, 0.0),
			Vector2(10.0, 4.0)
		]),
		Color("d9e2e5")
	)