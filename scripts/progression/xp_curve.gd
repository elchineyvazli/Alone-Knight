class_name XpCurve
extends RefCounted

const MAXIMUM_LEVEL: int = 20
const BASE_REQUIREMENT: int = 80
const LEVEL_INCREASE: int = 45


static func required_for(level: int) -> int:
	var safe_level: int = maxi(level, 1)

	return (
		BASE_REQUIREMENT
		+ (safe_level - 1) * LEVEL_INCREASE
	)