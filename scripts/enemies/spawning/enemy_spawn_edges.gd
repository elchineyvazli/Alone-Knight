class_name EnemySpawnEdges
extends RefCounted

var random: RandomNumberGenerator = RandomNumberGenerator.new()

func _init() -> void:
	random.randomize()

func next_position(half_size: Vector2) -> Vector2:
	var edge: int = random.randi_range(0, 3)

	match edge:
		0:
			return Vector2(
				random.randf_range(-half_size.x, half_size.x),
				-half_size.y
			)

		1:
			return Vector2(
				half_size.x,
				random.randf_range(-half_size.y, half_size.y)
			)

		2:
			return Vector2(
				random.randf_range(-half_size.x, half_size.x),
				half_size.y
			)

		_:
			return Vector2(
				-half_size.x,
				random.randf_range(-half_size.y, half_size.y)
			)