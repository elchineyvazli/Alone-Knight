class_name ShieldBashPose
extends RefCounted

var front_arm: Line2D
var weapon_pivot: Node2D
var shield_pivot: Node2D

func configure(root: Node2D) -> void:
	front_arm = root.get_node("FrontArm") as Line2D
	weapon_pivot = root.get_node("WeaponPivot") as Node2D
	shield_pivot = root.get_node("ShieldPivot") as Node2D

func apply(progress: float) -> void:
	var p: float = clampf(progress, 0.0, 1.0)
	var thrust: float = sin(p * PI)

	weapon_pivot.position = Vector2(-2.0, 12.0)
	weapon_pivot.rotation = -1.20

	front_arm.rotation = lerpf(
		-0.30,
		0.24,
		thrust
	)

	shield_pivot.position = Vector2(
		22.0 + thrust * 28.0,
		-2.0
	)

	shield_pivot.rotation = lerpf(
		-0.20,
		0.08,
		thrust
	)

	shield_pivot.scale = Vector2.ONE * (
		1.15 + thrust * 0.25
	)