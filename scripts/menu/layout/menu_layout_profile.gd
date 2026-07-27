class_name MenuLayoutProfile
extends RefCounted

const BASE_SIZE := Vector2(1280.0, 720.0)
const NAV_WIDTH := 340.0
const STATS_WIDTH := 302.0


static func build(viewport: Vector2) -> Dictionary:
	var height := maxf(viewport.y, 1.0)
	var aspect := viewport.x / height
	var compact := aspect < 1.55 or viewport.x < 1100.0
	var height_scale := clampf(height / BASE_SIZE.y, 0.78, 1.12)
	var nav_limit := 0.84 if compact else 1.05
	var nav_scale := minf(height_scale, nav_limit)
	var stats_scale := minf(height_scale, 1.04)
	var ui_scale := minf(height_scale, 0.84 if compact else 1.0)
	var margin := clampf(24.0 + (viewport.x - 1280.0) * 0.02, 18.0, 38.0)
	var nav_left := margin
	var nav_right := nav_left + NAV_WIDTH * nav_scale
	var stats_right := viewport.x - margin
	var stats_left := stats_right - STATS_WIDTH * stats_scale
	var center_ratio := 0.61 if compact else 0.555
	var center_x := viewport.x * center_ratio
	var left_limit := nav_right + 225.0 * ui_scale
	var right_edge := viewport.x - margin if compact else stats_left
	var right_limit := right_edge - 225.0 * ui_scale
	center_x = clampf(center_x, left_limit, right_limit)
	return {
		"compact": compact,
		"nav_scale": nav_scale,
		"stats_scale": stats_scale,
		"ui_scale": ui_scale,
		"margin": margin,
		"nav_left": nav_left,
		"nav_right": nav_right,
		"stats_left": stats_left,
		"stats_right": stats_right,
		"center_x": center_x
	}