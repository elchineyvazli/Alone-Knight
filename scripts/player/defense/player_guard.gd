class_name PlayerGuard
extends RefCounted

var damage_reduction: float = 0.90
var front_dot_threshold: float = 0.50
var knockback_multiplier: float = 0.20

func configure(stats: PlayerStats) -> void:
	damage_reduction = stats.guard_damage_reduction
	front_dot_threshold = stats.guard_front_dot
	knockback_multiplier = stats.guard_knockback_multiplier

func blocks(
	player_position: Vector2,
	facing: Vector2,
	guarding: bool,
	info: DamageInfo
) -> bool:
	if not guarding:
		return false

	var attacker_direction: Vector2 = _attacker_direction(
		player_position,
		info
	)

	if attacker_direction == Vector2.ZERO:
		return false

	return facing.normalized().dot(
		attacker_direction
	) >= front_dot_threshold

func reduced_damage(amount: float) -> float:
	return amount * (1.0 - damage_reduction)

func reduced_knockback(force: float) -> float:
	return force * knockback_multiplier

func _attacker_direction(
	player_position: Vector2,
	info: DamageInfo
) -> Vector2:
	if info.source is Node2D and is_instance_valid(info.source):
		var source_node: Node2D = info.source as Node2D
		return (
			source_node.global_position - player_position
		).normalized()

	if info.direction != Vector2.ZERO:
		return -info.direction.normalized()

	return Vector2.ZERO