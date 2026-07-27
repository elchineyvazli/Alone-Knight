class_name RankStorage
extends RefCounted


static func sync_with_progress() -> Array[StringName]:
	return sync_progress(
		int(GameSave.lifetime_kills),
		int(GameSave.captain_kills)
	)


static func sync_progress(
	lifetime_kills: int,
	captain_kills: int
) -> Array[StringName]:
	var unlocked := RankFileStore.load_unlocked()
	var newly_unlocked: Array[StringName] = []
	for rank: Dictionary in RankCatalog.all():
		var rank_id := StringName(rank["id"])
		var key := String(rank_id)
		if unlocked.has(key):
			continue
		if not RankCatalog.is_earned(
			rank, lifetime_kills, captain_kills
		):
			continue
		unlocked.append(key)
		newly_unlocked.append(rank_id)
	if not newly_unlocked.is_empty():
		RankFileStore.save_unlocked(unlocked)
	return newly_unlocked


static func load_unlocked() -> Array[String]:
	return RankFileStore.load_unlocked()


static func save_unlocked(unlocked: Array[String]) -> void:
	RankFileStore.save_unlocked(unlocked)


static func is_unlocked(rank_id: StringName) -> bool:
	sync_with_progress()
	return load_unlocked().has(String(rank_id))


static func highest_unlocked() -> StringName:
	sync_with_progress()
	return RankCatalog.highest(load_unlocked())


static func clear_all() -> void:
	RankFileStore.clear()


static func use_test_path(path: String) -> void:
	RankFileStore.use_path(path)


static func reset_path() -> void:
	RankFileStore.reset_path()
