class_name RunPose
extends RefCounted

var visual: Node2D
var shadow: Node2D
var cape: Node2D
var back_leg: Line2D
var front_leg: Line2D
var back_arm: Line2D
var front_arm: Line2D
var body: Node2D
var head: Node2D

func configure(root: Node2D) -> void:
	visual = root
	shadow = root.get_node("Shadow") as Node2D
	cape = root.get_node("Cape") as Node2D
	back_leg = root.get_node("BackLeg") as Line2D
	front_leg = root.get_node("FrontLeg") as Line2D
	back_arm = root.get_node("BackArm") as Line2D
	front_arm = root.get_node("FrontArm") as Line2D
	body = root.get_node("Body") as Node2D
	head = root.get_node("Head") as Node2D

func apply(gait: RunGait, state: StringName) -> void:
	_reset_pose()

	if state == &"berserk_dash":
		_apply_dash_pose()
		return

	var ratio: float = gait.speed_ratio

	if ratio <= 0.03:
		_apply_idle_pose()
		return

	var stride: float = gait.stride() * 14.0 * ratio
	var front_lift: float = gait.front_lift() * 3.5 * ratio
	var back_lift: float = gait.back_lift() * 3.5 * ratio

	front_leg.points = PackedVector2Array([
		Vector2.ZERO,
		Vector2(-8.0 + stride, 1.5 - front_lift)
	])

	back_leg.points = PackedVector2Array([
		Vector2.ZERO,
		Vector2(-8.0 - stride, -1.5 + back_lift)
	])

	var arm_swing: float = gait.shoulder_twist() * 0.72 * ratio

	back_arm.rotation = -arm_swing
	front_arm.rotation = arm_swing * 0.42

	var bounce: float = gait.body_bounce() * 1.8 * ratio

	body.position = Vector2(2.8 * ratio + bounce, 0.0)
	body.rotation = gait.shoulder_twist() * 0.075 * ratio

	head.position = Vector2(
		14.0 + bounce * 0.45,
		-body.rotation * 10.0
	)

	head.rotation = -body.rotation * 0.45
	visual.position = Vector2(bounce * 0.35, 0.0)

	cape.rotation = -0.10 * ratio
	cape.scale = Vector2(
		1.0 + 0.42 * ratio,
		1.0 - 0.12 * ratio
	)

	shadow.scale = Vector2(
		1.35 + bounce * 0.012,
		0.56 - bounce * 0.008
	)

func _reset_pose() -> void:
	visual.position = Vector2.ZERO

	front_leg.points = PackedVector2Array([
		Vector2.ZERO,
		Vector2(-17.0, 0.0)
	])

	back_leg.points = PackedVector2Array([
		Vector2.ZERO,
		Vector2(-17.0, 0.0)
	])

	front_arm.rotation = 0.0
	back_arm.rotation = 0.0

	body.position = Vector2.ZERO
	body.rotation = 0.0
	body.scale = Vector2(1.15, 0.88)

	head.position = Vector2(14.0, 0.0)
	head.rotation = 0.0

	cape.position = Vector2.ZERO
	cape.rotation = 0.0
	cape.scale = Vector2.ONE

	shadow.position = Vector2(-1.0, 8.0)
	shadow.scale = Vector2(1.35, 0.56)

func _apply_idle_pose() -> void:
	var breath: float = sin(
		Time.get_ticks_msec() * 0.0035
	)

	body.scale *= Vector2(
		1.0 - breath * 0.012,
		1.0 + breath * 0.018
	)

	head.position.x += breath * 0.35
	cape.rotation = breath * 0.015

func _apply_dash_pose() -> void:
	front_leg.points = PackedVector2Array([
		Vector2.ZERO,
		Vector2(-23.0, 4.0)
	])

	back_leg.points = PackedVector2Array([
		Vector2.ZERO,
		Vector2(-26.0, -4.0)
	])

	back_arm.rotation = -0.95
	front_arm.rotation = -0.70

	body.position = Vector2(6.0, 0.0)
	head.position = Vector2(20.0, 0.0)

	cape.rotation = -0.14
	cape.scale = Vector2(2.05, 0.68)
	shadow.scale = Vector2(1.60, 0.48)