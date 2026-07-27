extends Control

@onready var current_label: Label = $Card/Current
@onready var close_button: Button = $Card/Close
@onready var grid: GridContainer = $Card/Grid


func _ready() -> void:
	visible = false
	close_button.pressed.connect(close)
	MenuButtonStyler.apply([close_button], -1)
	var refresh_callable := Callable(self, "refresh")
	if not GameSave.is_connected("save_changed", refresh_callable):
		GameSave.connect("save_changed", refresh_callable)


func _unhandled_input(event: InputEvent) -> void:
	if visible and event.is_action_pressed("ui_cancel"):
		close()
		get_viewport().set_input_as_handled()


func open() -> void:
	visible = true
	refresh()
	close_button.grab_focus()


func close() -> void:
	visible = false


func refresh() -> void:
	RankStorage.sync_with_progress()
	current_label.text = "ACTIVE TITLE: " + ProfileData.rank_name()
	for child: Node in grid.get_children():
		child.queue_free()
	for rank: Dictionary in RankCatalog.all():
		grid.add_child(ProfileRankCardFactory.create(rank))
