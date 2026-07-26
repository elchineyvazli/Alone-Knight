class_name MusicController
extends Node

var players: Array[AudioStreamPlayer] = []
var active_index: int = 0
var transition: Tween


func _ready() -> void:
	for _index: int in range(2):
		var player := AudioStreamPlayer.new()
		player.bus = &"Music"
		player.volume_db = -60.0
		add_child(player)
		players.append(player)


func play(
	stream: AudioStream,
	fade_duration: float = 1.2,
	loop_enabled: bool = true
) -> void:
	if stream == null:
		return

	var active: AudioStreamPlayer = players[active_index]

	if active.playing and active.stream == stream:
		return

	var next_index: int = 1 - active_index
	var next: AudioStreamPlayer = players[next_index]
	var prepared: AudioStream = stream.duplicate()

	if prepared is AudioStreamOggVorbis:
		prepared.loop = loop_enabled

	next.stream = prepared
	next.volume_db = -60.0
	next.play()

	if transition != null and transition.is_valid():
		transition.kill()

	transition = create_tween()
	transition.set_trans(Tween.TRANS_SINE)
	transition.set_ease(Tween.EASE_IN_OUT)

	transition.tween_property(
		next,
		"volume_db",
		0.0,
		fade_duration
	)

	if active.playing:
		transition.parallel().tween_property(
			active,
			"volume_db",
			-60.0,
			fade_duration
		)
		transition.tween_callback(active.stop)

	active_index = next_index


func stop(fade_duration: float = 0.5) -> void:
	var active: AudioStreamPlayer = players[active_index]

	if not active.playing:
		return

	if transition != null and transition.is_valid():
		transition.kill()

	transition = create_tween()
	transition.tween_property(
		active,
		"volume_db",
		-60.0,
		fade_duration
	)
	transition.tween_callback(active.stop)