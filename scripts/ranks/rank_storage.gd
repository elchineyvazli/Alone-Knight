class_name RankStorage
extends RefCounted

const PATH := "user://alone_knight_ranks.cfg"
const SECTION := "ranks"


static func sync_with_progress() -> Array[StringName]:
	var unlocked: Array[String] = load_unlocked()
	var newly_unlocked: Array[StringName] = []

	for rank: Dictionary in RankCatalog.all():
		var rank_id := StringName(rank["id"])

		if unlocked.has(String(rank_id)):
			continue

		if not RankCatalog.is_earned(
			rank,
			int(GameSave.lifetime_kills),
			int(GameSave.captain_kills)
		):
			continue

		unlocked.append(String(rank_id))
		newly_unlocked.append(rank_id)

	if not newly_unlocked.is_empty():
		save_unlocked(unlocked)

	return newly_unlocked


static func load_unlocked() -> Array[String]:
	var config := ConfigFile.new()
	var result: Array[String] = []

	if config.load(PATH) != OK:
		return result

	var stored: Variant = config.get_value(
		SECTION,
		"unlocked",
		[]
	)

	if stored is Array:
		for entry: Variant in stored:
			var text := String(entry)
			if not text.is_empty():
				result.append(text)

	return result


static func save_unlocked(unlocked: Array[String]) -> void:
	var config := ConfigFile.new()
	config.set_value(SECTION, "unlocked", unlocked)

	var error: Error = config.save(PATH)
	if error != OK:
		push_warning(
			"Rank file could not be saved: %s" % error
		)


static func is_unlocked(rank_id: StringName) -> bool:
	sync_with_progress()
	return load_unlocked().has(String(rank_id))


static func highest_unlocked() -> StringName:
	sync_with_progress()
	return RankCatalog.highest(load_unlocked())


static func clear_all() -> void:
	if not FileAccess.file_exists(PATH):
		return

	DirAccess.remove_absolute(
		ProjectSettings.globalize_path(PATH)
	)