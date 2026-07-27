class_name ProfileSafeArea
extends RefCounted


static func resolve(viewport_size: Vector2) -> Rect2:
	var fallback := Rect2(Vector2.ZERO, viewport_size)
	var window_size := Vector2(DisplayServer.window_get_size())
	if window_size.x <= 0.0 or window_size.y <= 0.0:
		return fallback
	var native := DisplayServer.get_display_safe_area()
	if native.size.x <= 0 or native.size.y <= 0:
		return fallback
	var ratio := Vector2(
		viewport_size.x / window_size.x,
		viewport_size.y / window_size.y
	)
	var result := Rect2(
		Vector2(native.position) * ratio,
		Vector2(native.size) * ratio
	)
	if result.size.x < viewport_size.x * 0.55:
		return fallback
	if result.size.y < viewport_size.y * 0.55:
		return fallback
	return result
