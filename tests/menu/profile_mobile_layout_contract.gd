extends SceneTree

const HEADER := Vector2(1208.0, 132.0)
const IDENTITY := Vector2(300.0, 520.0)
const PORTRAIT := Vector2(500.0, 520.0)
const SIDE := Vector2(310.0, 250.0)

const CASES := [
	[Vector2(1280, 720), Rect2(0, 0, 1280, 720)],
	[Vector2(1440, 720), Rect2(0, 0, 1440, 720)],
	[Vector2(1560, 720), Rect2(36, 0, 1488, 720)],
	[Vector2(1600, 720), Rect2(44, 0, 1512, 720)],
	[Vector2(1680, 720), Rect2(48, 0, 1584, 720)],
	[Vector2(1136, 640), Rect2(28, 16, 1080, 608)],
	[Vector2(1024, 600), Rect2(36, 18, 952, 564)],
	[Vector2(960, 720), Rect2(24, 20, 912, 680)],
	[Vector2(1280, 800), Rect2(0, 20, 1280, 760)],
	[Vector2(800, 600), Rect2(30, 20, 740, 560)]
]


func _init() -> void:
	for test_case: Array in CASES:
		_validate(test_case[0], test_case[1])
	print("Profile mobile layout passed: %d cases" % CASES.size())
	quit()


func _validate(viewport: Vector2, safe: Rect2) -> void:
	var profile := ProfileLayoutProfile.build(viewport, safe)
	var scale_value := float(profile["scale"])
	var header_scale := float(profile["header_scale"])
	assert(scale_value >= 0.42 and scale_value <= 1.0)
	assert(header_scale >= 0.42 and header_scale <= 1.0)
	var header := Rect2(profile["header_position"], HEADER * header_scale)
	var identity := Rect2(profile["identity_position"], IDENTITY * scale_value)
	var portrait := Rect2(profile["portrait_position"], PORTRAIT * scale_value)
	var records := Rect2(profile["records_position"], SIDE * scale_value)
	var loadout := Rect2(profile["loadout_position"], SIDE * scale_value)
	_assert_inside(header, safe)
	_assert_inside(identity, safe)
	_assert_inside(portrait, safe)
	_assert_inside(records, safe)
	_assert_inside(loadout, safe)
	assert(identity.end.x <= portrait.position.x + 0.5)
	assert(portrait.end.x <= records.position.x + 0.5)
	assert(absf(records.position.x - loadout.position.x) <= 0.5)


func _assert_inside(rect: Rect2, safe: Rect2) -> void:
	assert(rect.position.x >= safe.position.x - 0.5)
	assert(rect.position.y >= safe.position.y - 0.5)
	assert(rect.end.x <= safe.end.x + 0.5)
	assert(rect.end.y <= safe.end.y + 0.5)
