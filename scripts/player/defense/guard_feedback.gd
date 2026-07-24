class_name GuardFeedback
extends RefCounted

const DURATION: float = 0.16

var visual: Node2D
var shield_pivot: Node2D
var remaining: float = 0.0

func configure(character_visual: Node2D) -> void:
	visual = character_visual
	shield_pivot = character_visual.get_node(
		"ShieldPivot"
	) as Node2D

func trigger() -> void:
	remaining = DURATION

func apply(delta: float) -> void:
	if shield_pivot == null:
		return

	shield_pivot.modulate = Color.WHITE

	if remaining <= 0.0:
		return

	remaining = maxf(0.0, remaining - delta)

	var progress: float = 1.0 - remaining / DURATION
	var pulse: float = sin(progress * PI)

	shield_pivot.position.x -= 8.0 * pulse
	shield_pivot.scale *= 1.0 + 0.15 * pulse
	shield_pivot.modulate = Color(
		1.0,
		0.93,
		0.65,
		1.0
	)

	if visual != null:
		visual.position.x -= 3.0 * pulse