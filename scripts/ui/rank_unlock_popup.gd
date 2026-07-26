extends Control

@onready var card: Control = $Card
@onready var title_label: Label = $Card/Title
@onready var description_label: Label = $Card/Description

var pending: Array[StringName] = []
var animation: Tween
var showing: bool = false
var initialized: bool = false


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	visible = false

	RankStorage.sync_with_progress()
	initialized = true

	GameSave.save_changed.connect(
		_on_progress_changed
	)


func _on_progress_changed() -> void:
	if not initialized:
		return

	for rank_id: StringName in RankStorage.sync_with_progress():
		pending.append(rank_id)

	if not showing:
		_show_next()


func _show_next() -> void:
	if pending.is_empty():
		showing = false
		visible = false
		return

	showing = true

	var rank_id: StringName = pending.pop_front()
	var rank: Dictionary = RankCatalog.find(rank_id)

	if rank.is_empty():
		_show_next()
		return

	title_label.text = String(rank["title"])
	description_label.text = String(rank["description"])

	visible = true
	modulate.a = 0.0
	card.pivot_offset = card.size * 0.5
	card.scale = Vector2(0.76, 0.76)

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