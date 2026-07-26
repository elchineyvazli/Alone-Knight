class_name EnemyDefinition
extends RefCounted

var kind: int = EnemyKind.SWORDSMAN
var display_name: String = "Swordsman"

var maximum_health: float = 120.0
var move_speed: float = 120.0
var acceleration: float = 820.0
var braking: float = 1100.0

var attack_start_distance: float = 92.0
var attack_range: float = 112.0
var attack_width: float = 62.0
var preferred_distance: float = 88.0
var retreat_distance: float = 0.0

var windup_time: float = 0.52
var commit_progress: float = 0.48
var hit_progress: float = 0.72
var recovery_time: float = 0.65
var reengage_delay: float = 0.20

var normal_damage: float = 20.0
var heavy_damage: float = 30.0
var heavy_every: int = 4

var normal_knockback: float = 135.0
var heavy_knockback: float = 340.0
var normal_stun: float = 0.22
var heavy_stun: float = 0.90

var ranged: bool = false
var projectile_speed: float = 650.0

var damage_taken_multiplier: float = 1.0
var knockback_multiplier: float = 1.0
var stun_multiplier: float = 1.0
var knockdown_threshold: float = 0.0

var visual_scale: float = 1.0
var body_radius: float = 20.0
var hurtbox_radius: float = 20.0

var armor_color: Color = Color("8e9aa3")
var accent_color: Color = Color("46545b")
var skin_color: Color = Color("c8b29a")
var cape_color: Color = Color.TRANSPARENT

var captain: bool = false