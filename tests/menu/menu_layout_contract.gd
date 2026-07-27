extends SceneTree

const CASES := [
	Vector2(1280.0, 720.0),
	Vector2(1440.0, 720.0),
	Vector2(1560.0, 720.0),
	Vector2(1600.0, 720.0),
	Vector2(1680.0, 720.0),
	Vector2(1136.0, 640.0),
	Vector2(1280.0, 800.0),
	Vector2(960.0, 720.0)
]


func _init() -> void:
	for viewport in CASES:
		_validate(viewport)
	print("Main menu layout contract passed: %d ratios" % CASES.size())
	quit()


func _validate(viewport: Vector2) -> void:
	var profile := MenuLayoutProfile.build(viewport)
	var half_character := 225.0 * float(profile["ui_scale"])
	assert(float(profile["nav_left"]) >= 0.0)
	assert(float(profile["nav_right"]) < viewport.x)
	assert(float(profile["center_x"]) - half_character > float(profile["nav_right"]))
	if not bool(profile["compact"]):
		assert(float(profile["stats_left"]) > float(profile["nav_right"]))
		assert(float(profile["center_x"]) + half_character < float(profile["stats_left"]))
	else:
		assert(float(profile["center_x"]) + half_character < viewport.x)