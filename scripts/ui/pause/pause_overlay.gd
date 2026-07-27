extends Control

const ARENA_SCENE := "res://scenes/main.tscn"
const MAIN_MENU_SCENE := "res://scenes/main_menu.tscn"

@onready var open_button: Button = $OpenButton
@onready var overlay: Control = $Overlay
@onready var menu_panel: Control = $Overlay/MenuPanel
@onready var settings_panel: Control = $Overlay/SettingsPanel

@onready var resume_button: Button = $Overlay/MenuPanel/Card/Resume
@onready var restart_button: Button = $Overlay/MenuPanel/Card/Restart
@onready var settings_button: Button = $Overlay/MenuPanel/Card/Settings
@onready var main_menu_button: Button = $Overlay/MenuPanel/Card/MainMenu

var result_screen: Control
var scene_change_started: bool = false


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	add_to_group("pause_overlay")

	open_button.pressed.connect(_open_pause)
	resume_button.pressed.connect(_close_pause)
	restart_button.pressed.connect(_restart_arena)
	settings_button.pressed.connect(_show_settings)
	main_menu_button.pressed.connect(_return_to_menu)

	settings_panel.connect(
		"back_requested",
		_show_pause_menu
	)

	MenuButtonStyler.apply([
		open_button,
		resume_button,
		restart_button,
		settings_button,
		main_menu_button
	])

	overlay.visible = false
	settings_panel.visible = false

	call_deferred("_find_result_screen")


func _process(_delta: float) -> void:
	if result_screen == null:
		_find_result_screen()

	if not overlay.visible:
		open_button.visible = not _result_is_visible()


func _unhandled_input(event: InputEvent) -> void:
	var requested: bool = (
		event.is_action_pressed("pause")
		or event.is_action_pressed("ui_cancel")
	)

	if not requested or scene_change_started:
		return

	get_viewport().set_input_as_handled()

	if overlay.visible:
		if settings_panel.visible:
			_show_pause_menu()
		else:
			_close_pause()
		return

	_open_pause()


func _open_pause() -> void:
	if _result_is_visible() or scene_change_started:
		return

	_release_combat_actions()
	GameInput.move_vector = Vector2.ZERO

	overlay.visible = true
	menu_panel.visible = true
	settings_panel.visible = false
	open_button.visible = false

	get_tree().paused = true
	resume_button.grab_focus()


func _close_pause() -> void:
	overlay.visible = false
	settings_panel.visible = false
	menu_panel.visible = true

	get_tree().paused = false
	open_button.visible = not _result_is_visible()


func _show_settings() -> void:
	menu_panel.visible = false
	settings_panel.visible = true


func _show_pause_menu() -> void:
	settings_panel.visible = false
	menu_panel.visible = true
	resume_button.grab_focus()


func _restart_arena() -> void:
	_change_scene(ARENA_SCENE)


func _return_to_menu() -> void:
	_change_scene(MAIN_MENU_SCENE)


func _change_scene(scene_path: String) -> void:
	if scene_change_started:
		return

	scene_change_started = true
	_prepare_scene_change()

	ScreenTransition.fade_to_scene(
		scene_path,
		0.34
	)


func _prepare_scene_change() -> void:
	_release_combat_actions()
	GameInput.move_vector = Vector2.ZERO

	var tree := get_tree()

	if tree == null:
		return

	for safe_zone: Node in tree.get_nodes_in_group(
		"safe_zone"
	):
		safe_zone.call(
			"disable_for_scene_change"
		)

	for spawner: Node in tree.get_nodes_in_group(
		"enemy_wave_spawner"
	):
		spawner.call(
			"stop_for_scene_change"
		)

	tree.paused = false


func _release_combat_actions() -> void:
	Input.action_release("attack")
	Input.action_release("guard")
	Input.action_release("berserk")


func _find_result_screen() -> void:
	var tree := get_tree()

	if tree == null:
		return

	result_screen = (
		tree.get_first_node_in_group(
			"run_result_screen"
		) as Control
	)


func _result_is_visible() -> bool:
	return (
		result_screen != null
		and is_instance_valid(result_screen)
		and result_screen.visible
	)
