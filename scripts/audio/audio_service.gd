extends Node

const MENU_MUSIC_PATH := (
	"res://assets/audio/music/"
	+ "menu_apocalypse_loop.ogg"
)
const INTRO_STING_PATH := (
	"res://assets/audio/ui/eetech_sting.ogg"
)
const FOCUS_SOUND_PATH := (
	"res://assets/audio/ui/menu_focus.ogg"
)
const PRESS_SOUND_PATH := (
	"res://assets/audio/ui/menu_press.ogg"
)

var music: MusicController
var ui_pool: UiSoundPool

var menu_music: AudioStream
var intro_sting: AudioStream
var focus_sound: AudioStream
var press_sound: AudioStream

var last_focus_ms: int = 0


func _ready() -> void:
	AudioBusSetup.ensure()

	music = MusicController.new()
	music.name = "MusicController"
	add_child(music)

	ui_pool = UiSoundPool.new()
	ui_pool.name = "UiSoundPool"
	add_child(ui_pool)

	menu_music = _load_stream(MENU_MUSIC_PATH)
	intro_sting = _load_stream(INTRO_STING_PATH)
	focus_sound = _load_stream(FOCUS_SOUND_PATH)
	press_sound = _load_stream(PRESS_SOUND_PATH)

	GameSettings.apply_runtime()


func play_menu_music(
	fade_duration: float = 1.4
) -> void:
	music.play(
		menu_music,
		fade_duration,
		true
	)


func stop_music(
	fade_duration: float = 0.5
) -> void:
	music.stop(fade_duration)


func play_intro_sting() -> void:
	ui_pool.play(intro_sting)


func play_ui_focus() -> void:
	var now: int = Time.get_ticks_msec()

	if now - last_focus_ms < 85:
		return

	last_focus_ms = now
	ui_pool.play(
		focus_sound,
		randf_range(0.98, 1.02)
	)


func play_ui_press() -> void:
	ui_pool.play(press_sound)


func _load_stream(path: String) -> AudioStream:
	if not ResourceLoader.exists(path):
		push_warning(
			"Audio file is missing: %s" % path
		)
		return null

	return load(path) as AudioStream