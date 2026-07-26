class_name CaptainChallenge
extends Node

const LINES: Array[String] = [
	"ALONE KNIGHT! FACE ME!",
	"YOUR LEGEND ENDS HERE!",
	"COME OUT AND DIE!",
	"YOU WILL FALL BEFORE ME!"
]

var actor: Node2D
var bubble: BattleCryBubble
var timer: float = 0.85

var random := RandomNumberGenerator.new()

func configure(owner_actor: Node2D) -> void:
	actor = owner_actor
	random.randomize()

	bubble = BattleCryBubble.new()
	bubble.name = "CaptainChallengeBubble"

	get_tree().current_scene.add_child(bubble)

func _process(delta: float) -> void:
	if actor == null or not is_instance_valid(actor):
		queue_free()
		return

	if bubble == null or not is_instance_valid(bubble):
		return

	bubble.global_position = (
		actor.global_position + Vector2(0.0, -92.0)
	)

	timer -= delta

	if timer > 0.0:
		return

	var line: String = LINES[
		random.randi_range(0, LINES.size() - 1)
	]

	bubble.show_message(line, 2.0)
	timer = random.randf_range(11.0, 17.0)

func _exit_tree() -> void:
	if bubble != null and is_instance_valid(bubble):
		bubble.queue_free()