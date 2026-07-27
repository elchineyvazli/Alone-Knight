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
var bubble_ready: bool = false


func configure(owner_actor: Node2D) -> void:
	actor = owner_actor
	random.randomize()

	set_process(false)

	bubble = BattleCryBubble.new()
	bubble.name = "BattleCryBubble"

	var scene: Node = get_tree().current_scene

	if scene == null:
		push_error(
			"Battle cry could not find the current scene."
		)
		return

	bubble.ready.connect(
		_on_bubble_ready,
		CONNECT_ONE_SHOT
	)

	scene.add_child.call_deferred(bubble)


func _process(delta: float) -> void:
	if not bubble_ready:
		return

	if actor == null or not is_instance_valid(actor):
		return

	if bubble == null or not is_instance_valid(bubble):
		return

	bubble.global_position = (
		actor.global_position
		+ Vector2(0.0, -72.0)
	)

	if _actor_is_dead():
		return

	if laugh_timer >= 0.0:
		_process_laugh(delta)
		return

	cry_timer -= delta

	if cry_timer > 0.0:
		return

	_show_next_cry()

	cry_timer = random.randf_range(
		4.0,
		7.5
	)


func _process_laugh(delta: float) -> void:
	laugh_timer -= delta

	if laugh_timer > 0.0:
		return

	laugh_timer = -1.0

	bubble.show_message(
		"HAHAHAHAHA!",
		1.5
	)


func _show_next_cry() -> void:
	if first_cry:
		first_cry = false

		bubble.show_message(
			"COME AT ME! I WANT TO FIGHT!",
			2.2
		)

		return

	var message: String = CRIES[
		random.randi_range(
			0,
			CRIES.size() - 1
		)
	]

	bubble.show_message(
		message,
		1.7
	)

	if message == "IS THAT ALL YOU'VE GOT?":
		laugh_timer = 1.45


func _on_bubble_ready() -> void:
	if bubble == null or not is_instance_valid(bubble):
		return

	bubble_ready = true
	set_process(true)


func _actor_is_dead() -> bool:
	if actor == null or not is_instance_valid(actor):
		return true

	if not actor.has_method("current_health"):
		return false

	return float(
		actor.call("current_health")
	) <= 0.0


func _exit_tree() -> void:
	if bubble != null and is_instance_valid(bubble):
		bubble.queue_free()
