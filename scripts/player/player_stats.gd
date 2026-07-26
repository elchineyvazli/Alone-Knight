class_name PlayerStats
extends RefCounted

var maximum_health: float = 100.0
var berserk_meter_maximum: float = 100.0
var berserk_reset_on_death: bool = true
var enemy_damage_multiplier: float = 0.35

var visual_scale: float = 1.35
var body_collision_radius: float = 17.0
var hurtbox_radius: float = 22.0

var move_speed: float = 245.0
var move_acceleration: float = 1450.0
var move_deceleration: float = 1750.0
var enemy_push_speed: float = 145.0

var hurt_time: float = 0.20
var knockdown_time: float = 1.10
var death_respawn_time: float = 2.00
var player_knockback_drag: float = 1050.0

var hit_invulnerability_time: float = 0.22
var guard_invulnerability_time: float = 0.08
var respawn_invulnerability_time: float = 1.00

var weapon_damage: float = 48.0
var attack_time: float = 0.46
var attack_move_multiplier: float = 0.28
var attack_range: float = 145.0
var attack_width: float = 150.0
var attack_knockback: float = 240.0
var attack_primary_progress: float = 0.30

var follow_up_progress: float = 0.72
var follow_up_radius: float = 108.0
var follow_up_damage_multiplier: float = 0.65
var follow_up_knockback: float = 175.0
var follow_up_stun: float = 0.28

var guard_damage_reduction: float = 0.90
var guard_move_multiplier: float = 0.55
var guard_front_dot: float = 0.50
var guard_knockback_multiplier: float = 0.20

var shield_bash_chance: float = 0.30
var shield_bash_time: float = 0.42
var shield_bash_hit_progress: float = 0.43
var shield_bash_damage: float = 24.0
var shield_bash_range: float = 92.0
var shield_bash_width: float = 115.0
var shield_bash_knockback: float = 360.0
var shield_bash_stun: float = 0.58

var berserk_damage_multiplier: float = 10.0
var berserk_distance: float = 330.0
var berserk_lane_width: float = 105.0
var berserk_stop_distance: float = 56.0

var berserk_knockback: float = 620.0
var berserk_hard_range: float = 180.0
var berserk_hard_width: float = 155.0
var berserk_hard_stun: float = 1.20

var berserk_shock_range: float = 310.0
var berserk_shock_width: float = 220.0
var berserk_shock_knockback: float = 175.0
var berserk_shock_stun: float = 0.85

var berserk_windup_time: float = 0.18
var berserk_dash_time: float = 0.40
var berserk_strike_time: float = 0.22

func normal_damage() -> float:
	return weapon_damage

func berserk_damage() -> float:
	return weapon_damage * berserk_damage_multiplier
