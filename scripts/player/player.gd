extends CharacterBody2D

@onready var movement: PlayerMovement = $Movement as PlayerMovement
@onready var combat: PlayerCombat = $Combat as PlayerCombat
@onready var character_visual: Node2D = $CharacterVisual as Node2D

var stats := PlayerStats.new()
var facing := Vector2.RIGHT

var attack_system: PlayerAttack
var defense: PlayerDefense
var reaction: PlayerReaction
var battle_cries: BattleCryController
var bleeding: PlayerBleeding
var berserk_meter: BerserkMeter
var pickup_receiver: PlayerPickupReceiver


func _ready() -> void:
	collision_layer = 1
	collision_mask = 2

	EquipmentStatApplier.apply(stats)
	PlayerBodySetup.apply(self, character_visual, stats)

	var runtime: Dictionary = PlayerRuntimeBuilder.build(
		self,
		movement,
		combat,
		stats,
		character_visual
	)

	berserk_meter = runtime["berserk_meter"] as BerserkMeter
	attack_system = runtime["attack_system"] as PlayerAttack
	defense = runtime["defense"] as PlayerDefense
	reaction = runtime["reaction"] as PlayerReaction
	battle_cries = runtime["battle_cries"] as BattleCryController
	bleeding = runtime["bleeding"] as PlayerBleeding
	pickup_receiver = runtime["pickup_receiver"] as PlayerPickupReceiver


func _physics_process(delta: float) -> void:
	var direction: Vector2 = _movement_input()
	var moving: bool = direction.length_squared() > 0.01

	if moving and not combat.is_direction_locked():
		facing = direction.normalized()

	combat.read_input(self, facing, moving)
	combat.tick(delta)
	reaction.tick(delta)
	_apply_motion(direction, delta)
	attack_system.update(self, combat, facing, stats)
	_update_visual(delta)
	defense.tick(delta)


func _apply_motion(
	direction: Vector2,
	delta: float
) -> void:
	if reaction.owns_motion():
		reaction.apply_motion(delta)
		movement.clamp_to_arena(self)
		return

	if combat.owns_motion():
		combat.apply_special_motion(self, delta)
		movement.clamp_to_arena(self)
		return

	movement.move_character(
		self,
		direction,
		combat.speed_multiplier(),
		delta
	)


func _update_visual(delta: float) -> void:
	character_visual.update_visual(
		velocity.length(),
		movement.move_speed,
		combat.visual_state(),
		combat.state_progress(),
		combat.is_guarding(),
		delta
	)
	character_visual.rotation = (
		facing.angle() + reaction.rotation_offset()
	)
	character_visual.scale = reaction.visual_scale()
	character_visual.modulate = reaction.visual_tint()


func receive_damage(info: DamageInfo) -> bool:
	return defense.receive_damage(info, facing)


func current_health() -> float:
	return defense.current_health()


func maximum_health() -> float:
	return defense.maximum_health()


func revive_for_new_run() -> void:
	facing = Vector2.RIGHT
	reaction.revive()


func add_berserk_energy(amount: float) -> void:
	if berserk_meter != null:
		berserk_meter.add_energy(amount)


func berserk_ready() -> bool:
	return berserk_meter != null and berserk_meter.is_ready()


func berserk_ratio() -> float:
	if berserk_meter == null:
		return 0.0
	return berserk_meter.ratio()


func berserk_value() -> float:
	if berserk_meter == null:
		return 0.0
	return berserk_meter.current


func berserk_maximum() -> float:
	if berserk_meter == null:
		return stats.berserk_meter_maximum
	return berserk_meter.maximum


func _on_player_depleted(_info) -> void:
	if stats.berserk_reset_on_death and berserk_meter != null:
		berserk_meter.reset()


func _movement_input() -> Vector2:
	var keyboard: Vector2 = Input.get_vector(
		"move_left",
		"move_right",
		"move_up",
		"move_down"
	)

	if GameInput.move_vector.length_squared() > keyboard.length_squared():
		return GameInput.move_vector

	return keyboard
