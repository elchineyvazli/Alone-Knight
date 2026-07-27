extends Control

@onready var art: TextureRect = $Art
@onready var pulse: ColorRect = $Pulse

var phase: float = 0.0
var pulse_tween: Tween
var focus_yaw: float = 0.0


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	resized.connect(_sync_art)
	call_deferred("_sync_art")


func _process(delta: float) -> void:
	phase += delta

	var idle_offset := Vector2(
		sin(phase * 0.19) * 4.0,
		cos(phase * 0.15) * 3.0
	)

	var focus_offset := Vector2(
		-focus_yaw * 13.0,
		0.0
	)

	art.position = idle_offset + focus_offset

	pulse.modulate.a = (
		0.018
		+ sin(phase * 0.65) * 0.006
	)


func set_focus_yaw(value: float) -> void:
	focus_yaw = clampf(value, -1.0, 1.0)


func pulse_character() -> void:
	if pulse_tween != null and pulse_tween.is_valid():
		pulse_tween.kill()

	pulse_tween = create_tween()
	pulse_tween.set_trans(Tween.TRANS_BACK)
	pulse_tween.set_ease(Tween.EASE_OUT)

	pulse_tween.tween_property(
		art,
		"scale",
		Vector2.ONE * 1.045,
		0.16
	)
	pulse_tween.parallel().tween_property(
		pulse,
		"modulate:a",
		0.11,
		0.12
	)
	pulse_tween.tween_property(
		art,
		"scale",
		Vector2.ONE * 1.025,
		0.28
	)
	pulse_tween.parallel().tween_property(
		pulse,
		"modulate:a",
		0.018,
		0.30
	)


func _sync_art() -> void:
	art.pivot_offset = size * 0.5
	art.scale = Vector2.ONE * 1.025
