extends Control

const MAIN_MENU_SCENE := (
	"res://scenes/main_menu.tscn"
)

@onready var logo_group: Control = $LogoGroup
@onready var logo: TextureRect = $LogoGroup/Logo
@onready var glow: TextureRect = $LogoGroup/Glow
@onready var signal_line: ColorRect = $LogoGroup/SignalLine

var current_tween: Tween
var elapsed: float = 0.0
var finished: bool = false
var full_intro: bool = false


func _ready() -> void:
	AudioService.stop_music(0.0)
	set_process(true)
	call_deferred("_start_intro")


func _process(delta: float) -> void:
	elapsed += delta


func _unhandled_input(event: InputEvent) -> void:
	if (
		not full_intro
		or finished
		or elapsed < IntroTiming.MINIMUM_SKIP_TIME
	):
		return

	if _is_skip_event(event):
		get_viewport().set_input_as_handled()
		_finish_intro(true)


func _start_intro() -> void:
	await get_tree().process_frame

	if not IntroState.should_play_full():
		_play_short_entry()
		return

	full_intro = true
	_prepare_visuals()
	AudioService.play_intro_sting()
	await _play_full_sequence()

	if not finished:
		_finish_intro(true)


func _prepare_visuals() -> void:
	logo_group.pivot_offset = logo_group.size * 0.5
	logo_group.scale = Vector2(0.965, 0.965)

	logo.modulate.a = 0.0
	glow.modulate.a = 0.0
	signal_line.modulate.a = 0.0

	var material := logo.material as ShaderMaterial
	material.set_shader_parameter("sweep", -0.30)
	material.set_shader_parameter("intensity", 0.0)


func _play_full_sequence() -> void:
	var material := logo.material as ShaderMaterial

	current_tween = create_tween()
	current_tween.set_trans(Tween.TRANS_QUINT)
	current_tween.set_ease(Tween.EASE_OUT)

	current_tween.tween_property(
		logo,
		"modulate:a",
		1.0,
		IntroTiming.REVEAL
	)
	current_tween.parallel().tween_property(
		logo_group,
		"scale",
		Vector2.ONE,
		IntroTiming.REVEAL
	)
	current_tween.parallel().tween_property(
		glow,
		"modulate:a",
		0.18,
		IntroTiming.REVEAL
	)
	current_tween.parallel().tween_property(
		signal_line,
		"modulate:a",
		0.30,
		IntroTiming.REVEAL
	)

	current_tween.tween_interval(
		IntroTiming.PRE_SWEEP_HOLD
	)

	current_tween.set_trans(Tween.TRANS_SINE)
	current_tween.set_ease(Tween.EASE_IN_OUT)

	current_tween.tween_property(
		material,
		"shader_parameter/sweep",
		1.30,
		IntroTiming.SWEEP
	)
	current_tween.parallel().tween_property(
		material,
		"shader_parameter/intensity",
		1.0,
		IntroTiming.SWEEP * 0.48
	)
	current_tween.parallel().tween_property(
		glow,
		"modulate:a",
		0.32,
		IntroTiming.SWEEP * 0.58
	)

	current_tween.tween_interval(
		IntroTiming.AFTERGLOW_HOLD
	)

	current_tween.set_trans(Tween.TRANS_SINE)
	current_tween.set_ease(Tween.EASE_IN)

	current_tween.tween_property(
		logo,
		"modulate:a",
		0.0,
		IntroTiming.FADE
	)
	current_tween.parallel().tween_property(
		glow,
		"modulate:a",
		0.0,
		IntroTiming.FADE * 0.82
	)
	current_tween.parallel().tween_property(
		signal_line,
		"modulate:a",
		0.0,
		IntroTiming.FADE * 0.70
	)

	await current_tween.finished


func _play_short_entry() -> void:
	await get_tree().create_timer(
		IntroTiming.SHORT_ENTRY_DELAY
	).timeout

	_finish_intro(false)


func _finish_intro(mark_seen: bool) -> void:
	if finished:
		return

	finished = true

	if current_tween != null and current_tween.is_valid():
		current_tween.kill()

	if mark_seen:
		IntroState.mark_seen()

	AudioService.play_menu_music(1.35)

	ScreenTransition.fade_to_scene(
		MAIN_MENU_SCENE,
		0.34 if full_intro else IntroTiming.SHORT_TRANSITION
	)


func _is_skip_event(event: InputEvent) -> bool:
	if event.is_action_pressed("ui_accept"):
		return true

	if event is InputEventScreenTouch:
		return event.pressed

	if event is InputEventMouseButton:
		return event.pressed

	return false