class_name ProfileData
extends RefCounted


static func rank_name() -> String:
	return RankCatalog.title_for(
		RankStorage.highest_unlocked()
	)


static func format_time(value: float) -> String:
	var total_seconds: int = maxi(int(value), 0)
	var hours: int = total_seconds / 3600
	var minutes: int = (total_seconds % 3600) / 60
	var seconds: int = total_seconds % 60

	if hours > 0:
		return "%02d:%02d:%02d" % [
			hours,
			minutes,
			seconds
		]

	return "%02d:%02d" % [
		minutes,
		seconds
	]


static func equipment_name(slot: StringName) -> String:
	var item_id: StringName = GameSave.equipped_id(slot)
	var item: EquipmentItem = EquipmentCatalog.find(item_id)

	if item == null:
		return "UNKNOWN"

	return item.display_name.to_upper()


static func xp_requirement() -> int:
	var level_value: int = int(GameSave.level)

	if level_value >= XpCurve.MAXIMUM_LEVEL:
		return 0

	return XpCurve.required_for(level_value)


static func xp_percent() -> float:
	var required: int = xp_requirement()

	if required <= 0:
		return 100.0

	return clampf(
		float(GameSave.current_xp)
		/ float(required)
		* 100.0,
		0.0,
		100.0
	)