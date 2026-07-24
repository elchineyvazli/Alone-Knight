class_name BerserkBreathPose
extends RefCounted

var visual: Node2D
var body: Node2D
var head: Node2D
var cape: Node2D
var shadow: Node2D

func configure(root: Node2D) -> void:
	visual = root
	body = root.get_node("Body") as Node2D
	head = root.get_node("Head") as Node2D
	cape = root.get_node("Cape") as Node2D
	shadow = root.get_node("Shadow") as Node2D

func apply(progress: float) -> void:
	var p: float = clampf(progress, 0.0, 1.0)
	var inhale_progress: float = clampf(
		p / 0.72,
		0.0,
		1.0
	)

	var inhale: float = _ease(inhale_progress)
	var tension: float = _ease(
		clampf((p - 0.62) / 0.38, 0.0, 1.0)
	)

	body.scale *= Vector2(
		1.0 - inhale * 0.06,
		1.0 + inhale * 0.20
	)

	body.position += Vector2(
		-4.5 * inhale,
		0.0
	)

	head.position += Vector2(
		-5.5 * inhale,
		0.0
	)

	cape.scale *= Vector2(
		0.92,
		1.0 + inhale * 0.10
	)

	shadow.scale *= Vector2(
		1.0 + inhale * 0.06,
		1.0 + inhale * 0.05
	)

	visual.position += Vector2(
		-3.0 * inhale,
		sin(p * 70.0) * tension * 0.55
	)

func _ease(value: float) -> float:
	return value * value * (3.0 - 2.0 * value)