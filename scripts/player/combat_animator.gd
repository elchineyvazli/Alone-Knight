extends Node

@onready var visual: Node2D = get_parent() as Node2D
@onready var front_arm: Line2D = visual.get_node("FrontArm")
@onready var weapon_pivot: Node2D = visual.get_node("WeaponPivot")
@onready var shield_pivot: Node2D = visual.get_node("ShieldPivot")
@onready var slash: Node2D = visual.get_node("Slash")

var weapon_pose := WeaponAttackPose.new()
var shield_bash_pose := ShieldBashPose.new()

func _ready() -> void:
	weapon_pose.configure(visual)
	shield_bash_pose.configure(visual)

func apply(
	speed_ratio: float,
	state: StringName,
	progress: float,
	guarding: bool
) -> void:
	_reset_combat_pose()

	match state:
		&"attack":
			weapon_pose.apply_attack(progress)

		&"shield_bash":
			shield_bash_pose.apply(progress)

		&"berserk_windup":
			weapon_pose.apply_berserk_windup(progress)

		&"berserk_dash":
			weapon_pose.apply_berserk_dash()

		&"berserk_strike":
			weapon_pose.apply_berserk_strike(progress)

		_:
			_free_pose(speed_ratio, guarding)

func _reset_combat_pose() -> void:
	weapon_pivot.position = Vector2(16.0, 8.0)
	weapon_pivot.rotation = 0.0

	shield_pivot.position = Vector2(3.0, -13.0)
	shield_pivot.rotation = -0.72
	shield_pivot.scale = Vector2(0.86, 0.86)
	shield_pivot.modulate = Color.WHITE

	slash.visible = false
	slash.rotation = 0.0
	slash.modulate = Color.WHITE
	slash.scale = Vector2.ONE

func _free_pose(
	speed_ratio: float,
	guarding: bool
) -> void:
	var sway: float = sin(
		Time.get_ticks_msec() * 0.009
	) * 0.06 * speed_ratio

	if guarding:
		front_arm.rotation = -0.18
		weapon_pivot.rotation = -0.10
		shield_pivot.position = Vector2(24.0, -2.0)
		shield_pivot.rotation = 0.0
		shield_pivot.scale = Vector2(1.12, 1.12)
	else:
		weapon_pivot.rotation = (
			0.10
			+ front_arm.rotation * 0.32
			+ sway
		)