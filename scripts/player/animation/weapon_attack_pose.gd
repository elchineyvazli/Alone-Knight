class_name WeaponAttackPose
extends RefCounted

var front_arm: Line2D
var weapon_pivot: Node2D
var shield_pivot: Node2D
var slash: Node2D

var breath_pose := BerserkBreathPose.new()

func configure(root: Node2D) -> void:
	front_arm = root.get_node("FrontArm") as Line2D
	weapon_pivot = root.get_node("WeaponPivot") as Node2D
	shield_pivot = root.get_node("ShieldPivot") as Node2D
	slash = root.get_node("Slash") as Node2D
	breath_pose.configure(root)

func apply_attack(progress: float) -> void:
	var p: float

	if progress < 0.62:
		p = _ease(progress / 0.62)
		weapon_pivot.rotation = lerpf(-1.38, 1.42, p)
		slash.rotation = 0.0
	else:
		p = _ease((progress - 0.62) / 0.38)
		weapon_pivot.rotation = lerpf(1.42, -0.55, p)
		slash.rotation = PI

	front_arm.rotation = weapon_pivot.rotation * 0.48
	_pull_shield_back()

	if progress > 0.15 and progress < 0.95:
		slash.visible = true
		slash.scale = Vector2.ONE * lerpf(
			0.95,
			1.35,
			sin(progress * PI)
		)

func apply_berserk_windup(progress: float) -> void:
	breath_pose.apply(progress)

	var p: float = _ease(progress)
	weapon_pivot.position = Vector2(12.0, 6.0)
	weapon_pivot.rotation = lerpf(0.10, -2.42, p)
	front_arm.rotation = weapon_pivot.rotation * 0.46

	_pull_shield_back()

func apply_berserk_dash() -> void:
	weapon_pivot.position = Vector2(12.0, 6.0)
	weapon_pivot.rotation = -2.42
	front_arm.rotation = -1.08

	_pull_shield_back()

func apply_berserk_strike(progress: float) -> void:
	var strike: float = clampf(
		(progress - 0.04) / 0.56,
		0.0,
		1.0
	)

	var snap: float = 1.0 - float(
		pow(1.0 - strike, 5.0)
	)

	weapon_pivot.rotation = lerpf(-2.42, 1.58, snap)
	front_arm.rotation = weapon_pivot.rotation * 0.46
	_pull_shield_back()

	if progress > 0.05:
		slash.visible = true
		slash.scale = Vector2.ONE * lerpf(
			1.45,
			2.15,
			snap
		)

func _pull_shield_back() -> void:
	shield_pivot.position = Vector2(-5.0, -16.0)
	shield_pivot.rotation = -1.04
	shield_pivot.scale = Vector2(0.78, 0.78)

func _ease(value: float) -> float:
	var p: float = clampf(value, 0.0, 1.0)
	return p * p * (3.0 - 2.0 * p)