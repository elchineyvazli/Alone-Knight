extends Control

signal rank_presented(rank_id: StringName)

@onready var card: Control = $Card
@onready var title_label: Label = $Card/Title
@onready var description_label: Label = $Card/Description

var queue := RankPopupQueue.new()
var animation: Tween
var showing := false
var initialized := false
var progress_callback: Callable


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	visible = false
	RankStorage.sync_with_progress()
	initialized = true
	progress_callback = Callable(self, "_on_progress_changed")
	if not GameSave.is_connected(
		"save_changed", progress_callback
	):
		GameSave.connect("save_changed", progress_callback)


func _exit_tree() -> void:
	if GameSave.is_connected(
		"save_changed", progress_callback
	):
		GameSave.disconnect("save_changed", progress_callback)


func _on_progress_changed() -> void:
	if not initialized:
		return
	queue.push_many(RankStorage.sync_with_progress())
	if not showing:
		_show_next()


func _show_next() -> void:
	var rank_id := queue.pop_next()
	if rank_id == &"":
		showing = false
		visible = false
		return
	var rank := RankCatalog.find(rank_id)
	if rank.is_empty():
		_show_next()
		return
	showing = true
	title_label.text = String(rank["title"])
	description_label.text = String(rank["description"])
	visible = true
	modulate.a = 0.0
	card.pivot_offset = card.size * 0.5
	card.scale = Vector2(0.76, 0.76)
	rank_presented.emit(rank_id)
	_play_animation()


func _play_animation() -> void:
	if animation != null and animation.is_valid():
		animation.kill()
	animation = create_tween()
	animation.set_trans(Tween.TRANS_BACK)
	animation.set_ease(Tween.EASE_OUT)
	animation.tween_property(
		self, "modulate:a", 1.0, 0.14
	)
	animation.parallel().tween_property(
		card, "scale", Vector2.ONE, 0.22
	)
	animation.tween_interval(1.75)
	animation.tween_property(
		self, "modulate:a", 0.0, 0.30
	)
	animation.tween_callback(
		Callable(self, "_show_next")
	)
