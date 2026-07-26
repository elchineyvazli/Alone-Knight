class_name RankCatalog
extends RefCounted

const FIRST_BLOOD: StringName = &"first_blood"
const TENFOLD: StringName = &"tenfold"
const HUNDRED_BANE: StringName = &"hundred_bane"
const IRON_SURVIVOR: StringName = &"iron_survivor"
const THE_UNBROKEN: StringName = &"the_unbroken"
const ARMYS_END: StringName = &"armys_end"
const CAPTAINS_BANE: StringName = &"captains_bane"
const THE_TEN_THOUSAND: StringName = &"the_ten_thousand"


static func all() -> Array[Dictionary]:
	return [
		_make(FIRST_BLOOD, "FIRST BLOOD",
			"Your name enters the arena record.", 1, 0, 1),
		_make(TENFOLD, "TENFOLD",
			"Ten enemies have fallen before you.", 10, 0, 2),
		_make(HUNDRED_BANE, "HUNDRED-BANE",
			"A hundred soldiers could not stop you.", 100, 0, 3),
		_make(IRON_SURVIVOR, "IRON SURVIVOR",
			"You endure where others disappear.", 500, 0, 4),
		_make(THE_UNBROKEN, "THE UNBROKEN",
			"One thousand deaths did not break you.", 1000, 0, 5),
		_make(ARMYS_END, "ARMY'S END",
			"An army has learned to fear one knight.", 2500, 0, 6),
		_make(CAPTAINS_BANE, "CAPTAIN'S BANE",
			"Twenty-five commanders have fallen.", 0, 25, 7),
		_make(THE_TEN_THOUSAND, "THE TEN THOUSAND",
			"The arena can no longer count the dead.", 10000, 0, 8)
	]


static func find(rank_id: StringName) -> Dictionary:
	for rank: Dictionary in all():
		if StringName(rank["id"]) == rank_id:
			return rank
	return {}


static func title_for(rank_id: StringName) -> String:
	var rank: Dictionary = find(rank_id)
	return "UNTESTED" if rank.is_empty() else String(rank["title"])


static func is_earned(
	rank: Dictionary,
	lifetime_kills: int,
	captain_kills: int
) -> bool:
	var captains: int = int(rank["captains"])
	if captains > 0:
		return captain_kills >= captains
	return lifetime_kills >= int(rank["kills"])


static func progress_text(
	rank: Dictionary,
	lifetime_kills: int,
	captain_kills: int
) -> String:
	var captains: int = int(rank["captains"])
	if captains > 0:
		return "%d / %d CAPTAINS" % [
			mini(captain_kills, captains), captains
		]

	var kills: int = int(rank["kills"])
	return "%d / %d LIFETIME KILLS" % [
		mini(lifetime_kills, kills), kills
	]


static func highest(unlocked: Array[String]) -> StringName:
	var result: StringName = &""
	var best_priority: int = -1

	for rank: Dictionary in all():
		var rank_id := StringName(rank["id"])
		if not unlocked.has(String(rank_id)):
			continue

		var priority: int = int(rank["priority"])
		if priority > best_priority:
			best_priority = priority
			result = rank_id

	return result


static func _make(
	rank_id: StringName,
	title: String,
	description: String,
	kills: int,
	captains: int,
	priority: int
) -> Dictionary:
	return {
		"id": rank_id,
		"title": title,
		"description": description,
		"kills": kills,
		"captains": captains,
		"priority": priority
	}