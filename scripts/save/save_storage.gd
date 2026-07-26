class_name SaveStorage
extends RefCounted

const SAVE_SECTION: String = "progress"
const META_SECTION: String = "meta"


static func load_into(
	path: String,
	target: Object
) -> Error:
	var config := ConfigFile.new()
	var error: Error = config.load(path)

	if error != OK:
		return error

	var payload: Dictionary = config.get_value(
		SAVE_SECTION,
		"payload",
		{}
	)

	if payload.is_empty():
		payload = _legacy_payload(config)

	_apply_payload(target, payload)
	return OK


static func save_from(
	path: String,
	source: Object,
	version: int
) -> Error:
	var config := ConfigFile.new()

	config.set_value(
		META_SECTION,
		"version",
		version
	)

	config.set_value(
		SAVE_SECTION,
		"payload",
		_build_payload(source)
	)

	return config.save(path)


static func _build_payload(source: Object) -> Dictionary:
	return {
		"level": int(source.get("level")),
		"current_xp": int(source.get("current_xp")),
		"lifetime_kills": int(source.get("lifetime_kills")),
		"best_run_kills": int(source.get("best_run_kills")),
		"best_survival_time": float(source.get("best_survival_time")),
		"captain_kills": int(source.get("captain_kills")),
		"total_runs": int(source.get("total_runs")),
		"equipped_weapon": String(source.get("equipped_weapon")),
		"equipped_shield": String(source.get("equipped_shield")),
		"equipped_armor": String(source.get("equipped_armor")),
		"equipped_helmet": String(source.get("equipped_helmet")),
		"equipped_cape": String(source.get("equipped_cape"))
	}


static func _legacy_payload(config: ConfigFile) -> Dictionary:
	return {
		"level": config.get_value(SAVE_SECTION, "level", 1),
		"current_xp": config.get_value(SAVE_SECTION, "current_xp", 0),
		"lifetime_kills": config.get_value(SAVE_SECTION, "lifetime_kills", 0),
		"best_run_kills": config.get_value(SAVE_SECTION, "best_run_kills", 0),
		"best_survival_time": config.get_value(
			SAVE_SECTION,
			"best_survival_time",
			0.0
		),
		"captain_kills": config.get_value(SAVE_SECTION, "captain_kills", 0),
		"total_runs": config.get_value(SAVE_SECTION, "total_runs", 0),
		"equipped_weapon": "knight_sword",
		"equipped_shield": "round_shield",
		"equipped_armor": "scout_armor",
		"equipped_helmet": "open_helm",
		"equipped_cape": "no_cape"
	}


static func _apply_payload(
	target: Object,
	payload: Dictionary
) -> void:
	target.set("level", maxi(int(payload.get("level", 1)), 1))
	target.set("current_xp", maxi(int(payload.get("current_xp", 0)), 0))
	target.set(
		"lifetime_kills",
		maxi(int(payload.get("lifetime_kills", 0)), 0)
	)
	target.set(
		"best_run_kills",
		maxi(int(payload.get("best_run_kills", 0)), 0)
	)
	target.set(
		"best_survival_time",
		maxf(float(payload.get("best_survival_time", 0.0)), 0.0)
	)
	target.set(
		"captain_kills",
		maxi(int(payload.get("captain_kills", 0)), 0)
	)
	target.set(
		"total_runs",
		maxi(int(payload.get("total_runs", 0)), 0)
	)
	target.set(
		"equipped_weapon",
		StringName(String(payload.get("equipped_weapon", "knight_sword")))
	)
	target.set(
		"equipped_shield",
		StringName(String(payload.get("equipped_shield", "round_shield")))
	)
	target.set(
		"equipped_armor",
		StringName(String(payload.get("equipped_armor", "scout_armor")))
	)
	target.set(
		"equipped_helmet",
		StringName(String(payload.get("equipped_helmet", "open_helm")))
	)
	target.set(
		"equipped_cape",
		StringName(String(payload.get("equipped_cape", "no_cape")))
	)