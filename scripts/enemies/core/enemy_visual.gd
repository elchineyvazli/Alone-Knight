class_name EnemyVisual
extends Node2D

var definition: EnemyDefinition

var hit_flash: float = 0.0
var attack_progress: float = -1.0
var walk_phase: float = 0.0
var move_ratio: float = 0.0

func configure(enemy_definition: EnemyDefinition) -> void:
	definition = enemy_definition
	scale = Vector2.ONE * definition.visual_scale
	queue_redraw()

func flash_hit() -> void:
	hit_flash = 0.12
	queue_redraw()

func set_attack_progress(value: float) -> void:
	attack_progress = value
	queue_redraw()

func update_locomotion(
	speed: float,
	maximum_speed: float,
	delta: float
) -> void:
	move_ratio = clampf(
		speed / maxf(maximum_speed, 1.0),
		0.0,
		1.0
	)

	walk_phase += delta * 10.0 * move_ratio
	queue_redraw()

func _process(delta: float) -> void:
	if hit_flash <= 0.0:
		return

	hit_flash = maxf(0.0, hit_flash - delta)
	queue_redraw()

func _draw() -> void:
	if definition == null:
		return

	var stride: float = (
		sin(walk_phase) * 7.0 * move_ratio
	)

	var hand: Vector2 = EnemyBodyDrawing.draw(
		self,
		definition,
		stride,
		hit_flash > 0.0
	)

	EnemyWeaponDrawing.draw(
		self,
		definition,
		hand,
		attack_progress
	)