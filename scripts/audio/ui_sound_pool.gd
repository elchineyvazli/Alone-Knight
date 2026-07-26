class_name UiSoundPool
extends Node

const PLAYER_COUNT: int = 5

var players: Array[AudioStreamPlayer] = []
var next_index: int = 0


func _ready() -> void:
	for _index: int in range(PLAYER_COUNT):
		var player := AudioStreamPlayer.new()
		player.bus = &"UI"
		add_child(player)
		players.append(player)


func play(
	stream: AudioStream,
	pitch: float = 1.0
) -> void:
	if stream == null:
		return

	var player: AudioStreamPlayer = players[
		next_index
	]

	next_index = (
		next_index + 1
	) % players.size()

	player.stop()
	player.stream = stream
	player.pitch_scale = pitch
	player.volume_db = 0.0
	player.play()