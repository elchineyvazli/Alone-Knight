class_name BattleCryController
extends Node

const CRIES: Array[String] = [
	"COME AT ME!",
	"I WANT TO FIGHT!",
	"HRRRRR!",
	"IS THAT ALL YOU'VE GOT?"
]

var actor: Node2D
var bubble: BattleCryBubble
var random := RandomNumberGenerator.new()

var cry_timer: float = 1.0
var laugh_timer: float = -1.0
var first_cry: bool = true

func configure(owner_actor: Node2D) -> void:
	actor = owner_actor
	random.randomize()

	bubble = BattleCryBubble.new()
	bubble.name = "BattleCryBubble"
	get_tree().current_scene.add_child(bubble)

func _process(delta: float) -> void:
	if actor == null or not is_instance_valid(actor):
		return

	bubble.global_position = (
		actor.global_position + Vector2(0.0, -72.0)
	)

	if _actor_is_dead():
		return

	if laugh_timer >= 0.0:
		laugh_timer -= delta

		if laugh_timer <= 0.0:
			laugh_timer = -1.0
			bubble.show_message("HAHAHAHAHA!", 1.5)

		return

	cry_timer -= delta

	if cry_timer > 0.0:
		return

	if first_cry:
		first_cry = false
		bubble.show_message(
			"COME AT ME! I WANT TO FIGHT!",
			2.2
		)
	else:
		var message: String = CRIES[
			random.randi_range(0, CRIES.size() - 1)
		]

		bubble.show_message(message, 1.7)

		if message == "IS THAT ALL YOU'VE GOT?":
			laugh_timer = 1.45

	cry_timer = random.randf_range(4.0, 7.5)

func _actor_is_dead() -> bool:
	if not actor.has_method("current_health"):
		return false

	return float(actor.call("current_health")) <= 0.0

func _exit_tree() -> void:
	if bubble != null and is_instance_valid(bubble):
		bubble.queue_free()