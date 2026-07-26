extends Camera2D

var defense: Node
var trauma: float = 0.0
var random := RandomNumberGenerator.new()


func _ready() -> void:
	random.randomize()
	call_deferred("_bind_defense")


func _process(delta: float) -> void:
	if defense == null:
		_bind_defense()

	if not GameSettings.camera_shake_enabled:
		trauma = 0.0
		_return_to_center(delta)
		return

	trauma = maxf(
		0.0,
		trauma - delta * 1.8
	)

	var power: float = trauma * trauma

	if power <= 0.001:
		_return_to_center(delta)
		return

	var quality: float = (
		GameSettings.effect_scale()
	)

	offset = Vector2(
		random.randf_range(-1.0, 1.0),
		random.randf_range(-1.0, 1.0)
	) * 9.0 * power * quality

	rotation = random.randf_range(
		-0.018,
		0.018
	) * power * quality


func _return_to_center(delta: float) -> void:
	var weight: float = clampf(
		delta * 12.0,
		0.0,
		1.0
	)

	offset = offset.lerp(
		Vector2.ZERO,
		weight
	)

	rotation = lerpf(
		rotation,
		0.0,
		weight
	)


func _bind_defense() -> void:
	var player: Node = get_parent()

	if player == null:
		return

	defense = player.get_node_or_null(
		"Defense"
	)

	if defense == null:
		return

	var damage_callable := Callable(
		self,
		"_on_damage_resolved"
	)

	if not defense.is_connected(
		"damage_resolved",
		damage_callable
	):
		defense.connect(
			"damage_resolved",
			damage_callable
		)


func _on_damage_resolved(
	info: DamageInfo,
	blocked: bool
) -> void:
	if blocked:
		return

	trauma = minf(
		1.0,
		trauma
		+ maxf(info.amount, 0.0) / 70.0
		+ maxf(info.knockback, 0.0) / 1200.0
	)