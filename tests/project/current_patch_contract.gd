extends SceneTree

const SCRIPTS := [
	"res://scripts/menu/profile/profile_google_account_view.gd",
	"res://scripts/enemies/core/enemy_actor.gd",
	"res://scripts/enemies/core/enemy_actor_bootstrap.gd",
	"res://scripts/enemies/core/enemy_actor_motion.gd",
	"res://scripts/enemies/core/enemy_actor_death.gd",
	"res://scripts/ranks/rank_file_store.gd",
	"res://scripts/ranks/rank_storage.gd",
	"res://scripts/ranks/rank_popup_queue.gd",
	"res://scripts/ui/rank_unlock_popup.gd"
]

const SCENES := [
	"res://scenes/ui/hud/rank_unlock_popup.tscn",
	"res://scenes/ui/hud/top_hud.tscn",
	"res://scenes/menu/profile_menu.tscn",
	"res://scenes/menu/profile_warrior_portrait.tscn"
]


func _init() -> void:
	for path: String in SCRIPTS:
		assert(ResourceLoader.exists(path))
		assert(load(path) != null)
	for path: String in SCENES:
		assert(ResourceLoader.exists(path))
		assert(load(path) != null)
	_validate_manifest()
	_validate_first_blood_threshold()
	print("Current patch contract passed")
	quit()


func _validate_manifest() -> void:
	var path := "res://android/build/src/main/AndroidManifest.xml"
	var source := FileAccess.get_file_as_string(path)
	assert(
		"com.godot.game.auth.GoogleAuthPlugin" in source
	)
	assert(
		source.find(
			"com.elchineyvazli.aloneknight.auth.GoogleAuthPlugin"
		) == -1
	)


func _validate_first_blood_threshold() -> void:
	var rank := RankCatalog.find(RankCatalog.FIRST_BLOOD)
	assert(not rank.is_empty())
	assert(int(rank["kills"]) == 1)
	assert(int(rank["captains"]) == 0)
