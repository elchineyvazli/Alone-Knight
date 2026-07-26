class_name IntroState
extends RefCounted

const PATH := "user://alone_knight_intro.cfg"
const SECTION := "studio_intro"
const CURRENT_VERSION: int = 1


static func should_play_full() -> bool:
	var config := ConfigFile.new()

	if config.load(PATH) != OK:
		return true

	var seen_version: int = int(
		config.get_value(
			SECTION,
			"seen_version",
			0
		)
	)

	return seen_version < CURRENT_VERSION


static func mark_seen() -> void:
	var config := ConfigFile.new()
	config.load(PATH)

	config.set_value(
		SECTION,
		"seen_version",
		CURRENT_VERSION
	)

	var error: Error = config.save(PATH)

	if error != OK:
		push_warning(
			"Intro state could not be saved: %s"
			% error
		)


static func reset_seen() -> void:
	if not FileAccess.file_exists(PATH):
		return

	DirAccess.remove_absolute(
		ProjectSettings.globalize_path(PATH)
	)