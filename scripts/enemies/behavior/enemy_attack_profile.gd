class_name EnemyAttackProfile
extends RefCounted

var move_speed: float = 120.0
var acceleration: float = 820.0
var braking: float = 1100.0

var attack_start_distance: float = 92.0
var attack_range: float = 112.0
var attack_width: float = 62.0

var initial_wait: float = 0.35
var windup_time: float = 0.52
var commit_progress: float = 0.48
var hit_progress: float = 0.72
var recovery_time: float = 0.65
var reengage_delay: float = 0.20