class_name TestDummyAttackPattern
extends RefCounted

var connected_hits: int = 0

func next_hit(
	attacker: Node,
	direction: Vector2
) -> DamageInfo:
	connected_hits += 1

	var heavy: bool = connected_hits % 4 == 0

	if heavy:
		return DamageInfo.new(
			30.0,
			direction,
			340.0,
			true,
			attacker,
			0.90
		)

	return DamageInfo.new(
		20.0,
		direction,
		135.0,
		false,
		attacker,
		0.22
	)