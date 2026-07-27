class_name ProfileMenuNavigation
extends RefCounted

const MAIN_MENU_SCENE := "res://scenes/main_menu.tscn"

var rank_gallery: Control


func configure(
	back_button: Button,
	ranks_button: Button,
	gallery: Control
) -> void:
	rank_gallery = gallery
	back_button.pressed.connect(_on_back_pressed)
	ranks_button.pressed.connect(_on_ranks_pressed)


func _on_back_pressed() -> void:
	ScreenTransition.fade_to_scene(MAIN_MENU_SCENE, 0.32)


func _on_ranks_pressed() -> void:
	rank_gallery.call("open")