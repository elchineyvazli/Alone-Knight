class_name RankFileStore
extends RefCounted

const DEFAULT_PATH := "user://alone_knight_ranks.cfg"
const SECTION := "ranks"

static var active_path := DEFAULT_PATH


static func load_unlocked() -> Array[String]:
	var config := ConfigFile.new()
	var result: Array[String] = []
	if config.load(active_path) != OK:
		return result
	var stored: Variant = config.get_value(
		SECTION, "unlocked", []
	)
	if stored is Array:
		for entry: Variant in stored:
			var text := String(entry)
			if not text.is_empty() and not result.has(text):
				result.append(text)
	return result


static func save_unlocked(unlocked: Array[String]) -> void:
	var config := ConfigFile.new()
	config.set_value(SECTION, "unlocked", unlocked)
	var error := config.save(active_path)
	if error != OK:
		push_warning(
			"Rank file could not be saved: %s" % error
		)


static func clear() -> void:
	if not FileAccess.file_exists(active_path):
		return
	DirAccess.remove_absolute(
		ProjectSettings.globalize_path(active_path)
	)


static func use_path(path: String) -> void:
	active_path = path if not path.is_empty() else DEFAULT_PATH


static func reset_path() -> void:
	active_path = DEFAULT_PATH
