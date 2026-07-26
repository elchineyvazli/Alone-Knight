class_name EnemyDropTable
extends RefCounted


static func roll(enemy_kind: int) -> Array[DropReward]:
	var rewards: Array[DropReward] = []

	match enemy_kind:
		EnemyKind.SPEARMAN:
			_try_add(
				rewards,
				0.10,
				DropKind.HEALTH_POTION,
				30.0
			)
			_try_add(
				rewards,
				0.08,
				DropKind.BERSERK_SHARD,
				18.0
			)

		EnemyKind.ARCHER:
			_try_add(
				rewards,
				0.08,
				DropKind.HEALTH_POTION,
				30.0
			)
			_try_add(
				rewards,
				0.10,
				DropKind.BERSERK_SHARD,
				18.0
			)

		EnemyKind.HEAVY:
			_try_add(
				rewards,
				0.22,
				DropKind.HEALTH_POTION,
				35.0
			)
			_try_add(
				rewards,
				0.22,
				DropKind.BERSERK_SHARD,
				24.0
			)

		EnemyKind.CAPTAIN:
			rewards.append(
				DropReward.new(
					DropKind.HEALTH_POTION,
					45.0
				)
			)

			rewards.append(
				DropReward.new(
					DropKind.BERSERK_SHARD,
					30.0
				)
			)

		_:
			_try_add(
				rewards,
				0.08,
				DropKind.HEALTH_POTION,
				30.0
			)
			_try_add(
				rewards,
				0.06,
				DropKind.BERSERK_SHARD,
				18.0
			)

	return rewards


static func _try_add(
	rewards: Array[DropReward],
	chance: float,
	kind: int,
	amount: float
) -> void:
	if randf() > chance:
		return

	rewards.append(
		DropReward.new(kind, amount)
	)