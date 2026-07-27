class_name MainMenuNavigationController
extends RefCounted

const ARENA := "res://scenes/main.tscn"
const EQUIPMENT := "res://scenes/menu/equipment_menu.tscn"
const PROFILE := "res://scenes/menu/profile_menu.tscn"
const SETTINGS := "res://scenes/menu/settings_menu.tscn"

var notice: Label


func configure(
	play: Button,
	equipment: Button,
	profile: Button,
	settings: Button,
	google: Button,
	account: Label,
	notice_node: Label
) -> void:
	notice = notice_node
	account.text = "GUEST ACCOUNT\nLOCAL SAVE ACTIVE"
	play.pressed.connect(_open_scene.bind(ARENA))
	equipment.pressed.connect(_open_or_report.bind(EQUIPMENT, "ARMORY"))
	profile.pressed.connect(_open_or_report.bind(PROFILE, "PROFILE"))
	settings.pressed.connect(_open_or_report.bind(SETTINGS, "SETTINGS"))
	google.pressed.connect(_google_unavailable)


func _google_unavailable() -> void:
	notice.text = "GOOGLE ACCOUNT LINK IS NOT ACTIVE YET"


func _open_or_report(scene_path: String, page_name: String) -> void:
	if ResourceLoader.exists(scene_path):
		_open_scene(scene_path)
	else:
		notice.text = "%s PAGE IS NOT AVAILABLE" % page_name


func _open_scene(scene_path: String) -> void:
	ScreenTransition.fade_to_scene(scene_path, 0.34)