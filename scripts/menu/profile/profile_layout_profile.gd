class_name ProfileLayoutProfile
extends RefCounted

const HEADER_SIZE := Vector2(1208.0, 132.0)
const IDENTITY_SIZE := Vector2(300.0, 520.0)
const PORTRAIT_SIZE := Vector2(500.0, 520.0)
const SIDE_SIZE := Vector2(310.0, 250.0)


static func build(
	viewport: Vector2,
	safe_rect: Rect2 = Rect2()
) -> Dictionary:
	var safe := _safe_rect(viewport, safe_rect)
	var margin := clampf(safe.size.y * 0.022, 12.0, 26.0)
	var gap := clampf(safe.size.x * 0.014, 12.0, 18.0)
	var inner_width := safe.size.x - margin * 2.0
	var content_width := (
		IDENTITY_SIZE.x + PORTRAIT_SIZE.x + SIDE_SIZE.x
	)
	var width_scale := (inner_width - gap * 2.0) / content_width
	var header_scale := minf(width_scale, inner_width / HEADER_SIZE.x)
	var content_y := (
		safe.position.y + margin
		+ HEADER_SIZE.y * header_scale + gap
	)
	var available_height := (
		safe.end.y - margin - content_y
	)
	var height_scale := available_height / PORTRAIT_SIZE.y
	var scale_value := clampf(
		minf(width_scale, height_scale), 0.42, 1.0
	)
	header_scale = clampf(minf(header_scale, scale_value), 0.42, 1.0)
	content_y = (
		safe.position.y + margin
		+ HEADER_SIZE.y * header_scale + gap
	)
	var identity_x := safe.position.x + margin
	var records_x := (
		safe.end.x - margin - SIDE_SIZE.x * scale_value
	)
	var left_edge := (
		identity_x + IDENTITY_SIZE.x * scale_value + gap
	)
	var right_edge := records_x - gap
	var portrait_x := (
		left_edge + right_edge - PORTRAIT_SIZE.x * scale_value
	) * 0.5
	return {
		"scale": scale_value,
		"header_scale": header_scale,
		"compact": scale_value < 0.72,
		"safe_rect": safe,
		"header_position": Vector2(
			safe.position.x + (safe.size.x - HEADER_SIZE.x * header_scale) * 0.5,
			safe.position.y + margin
		),
		"identity_position": Vector2(identity_x, content_y),
		"portrait_position": Vector2(portrait_x, content_y),
		"records_position": Vector2(records_x, content_y),
		"loadout_position": Vector2(
			records_x,
			content_y + (SIDE_SIZE.y + 20.0) * scale_value
		)
	}


static func _safe_rect(viewport: Vector2, candidate: Rect2) -> Rect2:
	if candidate.size.x <= 0.0 or candidate.size.y <= 0.0:
		return Rect2(Vector2.ZERO, viewport)
	return candidate.intersection(Rect2(Vector2.ZERO, viewport))
