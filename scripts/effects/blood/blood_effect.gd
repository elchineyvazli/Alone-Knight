class_name BloodEffect
extends Node2D

var particles: Array[Dictionary] = []
var age: float = 0.0
var lifetime: float = 4.5

func _ready() -> void:
	add_to_group("blood_effect")

func configure(
	direction: Vector2,
	count: int,
	power: float,
	duration: float
) -> void:
	lifetime = duration

	var random := RandomNumberGenerator.new()
	random.randomize()

	var base_direction: Vector2 = direction.normalized()

	if base_direction == Vector2.ZERO:
		base_direction = Vector2.RIGHT

	for index: int in range(count):
		var angle: float = random.randf_range(-1.05, 1.05)
		var speed: float = random.randf_range(
			power * 0.35,
			power
		)

		particles.append({
			"position": Vector2.ZERO,
			"velocity": base_direction.rotated(angle) * speed,
			"radius": random.randf_range(1.8, 4.8)
		})

	queue_redraw()

func _process(delta: float) -> void:
	age += delta

	for particle: Dictionary in particles:
		var position: Vector2 = particle["position"]
		var velocity: Vector2 = particle["velocity"]

		position += velocity * delta
		velocity = velocity.move_toward(
			Vector2.ZERO,
			210.0 * delta
		)

		particle["position"] = position
		particle["velocity"] = velocity

	queue_redraw()

	if age >= lifetime:
		queue_free()

func _draw() -> void:
	var alpha: float = 1.0

	if age > lifetime - 1.2:
		alpha = clampf(
			(lifetime - age) / 1.2,
			0.0,
			1.0
		)

	for particle: Dictionary in particles:
		draw_circle(
			particle["position"],
			float(particle["radius"]),
			Color(0.52, 0.015, 0.025, alpha)
		)