class_name EnemyCatalog
extends RefCounted

static func create(kind: int) -> EnemyDefinition:
	match kind:
		EnemyKind.SPEARMAN:
			return SpearmanDefinition.build()

		EnemyKind.ARCHER:
			return ArcherDefinition.build()

		EnemyKind.HEAVY:
			return HeavyDefinition.build()

		EnemyKind.CAPTAIN:
			return CaptainDefinition.build()

		_:
			return SwordsmanDefinition.build()