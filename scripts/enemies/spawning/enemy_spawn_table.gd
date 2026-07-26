class_name EnemySpawnTable
extends RefCounted

var random := RandomNumberGenerator.new()

func _init() -> void:
	random.randomize()

func choose(elapsed: float) -> int:
	var roll: float = random.randf()

	if elapsed < 20.0:
		if roll < 0.80:
			return EnemyKind.SWORDSMAN
		if roll < 0.95:
			return EnemyKind.SPEARMAN
		return EnemyKind.HEAVY

	if elapsed < 60.0:
		if roll < 0.58:
			return EnemyKind.SWORDSMAN
		if roll < 0.80:
			return EnemyKind.SPEARMAN
		if roll < 0.90:
			return EnemyKind.ARCHER
		return EnemyKind.HEAVY

	if roll < 0.42:
		return EnemyKind.SWORDSMAN

	if roll < 0.67:
		return EnemyKind.SPEARMAN

	if roll < 0.85:
		return EnemyKind.ARCHER

	return EnemyKind.HEAVY