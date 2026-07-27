extends SceneTree

const CASES := [
	Vector2(1280.0, 720.0), Vector2(1440.0, 720.0),
	Vector2(1560.0, 720.0), Vector2(1600.0, 720.0),
	Vector2(1680.0, 720.0), Vector2(1136.0, 640.0),
	Vector2(1280.0, 800.0), Vector2(960.0, 720.0)
]


func _init() -> void:
	for viewport: Vector2 in CASES:
		_validate(viewport)
	print("Profile dossier layout passed: %d ratios" % CASES.size())
	quit()


func _validate(viewport: Vector2) -> void:
	var profile := ProfileLayoutProfile.build(viewport)
	var scale_value := float(profile["scale"])
	var identity: Vector2 = profile["identity_position"]
	var portrait: Vector2 = profile["portrait_position"]
	var records: Vector2 = profile["records_position"]
	var loadout: Vector2 = profile["loadout_position"]
	assert(identity.x >= 0.0)
	assert(identity.x + 300.0 * scale_value < portrait.x)
	assert(portrait.x + 500.0 * scale_value < records.x)
	assert(records.x + 310.0 * scale_value <= viewport.x)
	assert(loadout.y + 250.0 * scale_value <= viewport.y)
