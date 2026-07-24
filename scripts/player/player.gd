extends CharacterBody2D

@onready var movement: PlayerMovement = (
	$Movement as PlayerMovement
)

@onready var combat: PlayerCombat = (
	$Combat as PlayerCombat
)

@onready var character_visual: Node2D = (
	$CharacterVisual as Node2D
)

var stats := PlayerStats.new()
var facing := Vector2.RIGHT

var attack_system: PlayerAttack
var defense: PlayerDefense
var reaction: PlayerReaction
var battle_cries: BattleCryController
var bleeding: PlayerBleeding

func _ready() -> void:
	collision_layer = 1
	collision_mask = 2

	PlayerBodySetup.apply(
		self,
		character_visual,
		stats
	)

	movement.configure(stats)
	combat.configure(stats)

	attack_system = PlayerAttack.new()
	attack_system.name = "AttackSystem"
	add_child(attack_system)

	defense = PlayerDefense.new()
	defense.name = "Defense"
	add_child(defense)

	defense.configure(
		self,
		combat,
		stats,
		character_visual
	)

	reaction = PlayerReaction.new()
	reaction.name = "Reaction"
	add_child(reaction)

	reaction.configure(
		self,
		combat,
		defense,
		stats,
		character_visual
	)

	battle_cries = BattleCryController.new()
	battle_cries.name = "BattleCries"
	add_child(battle_cries)
	battle_cries.configure(self)

	bleeding = PlayerBleeding.new()
	bleeding.name = "Bleeding"
	add_child(bleeding)
	bleeding.configure(self, defense)

func _physics_process(delta: float) -> void:
	var direction: Vector2 = _movement_input()
	var moving: bool = direction.length_squared() > 0.01

	if moving and not combat.is_direction_locked():
		facing = direction.normalized()

	combat.read_input(self, facing, moving)
	combat.tick(delta)
	reaction.tick(delta)

	if reaction.owns_motion():
		reaction.apply_motion(delta)
		movement.clamp_to_arena(self)

	elif combat.owns_motion():
		combat.apply_special_motion(self, delta)
		movement.clamp_to_arena(self)

	else:
		movement.move_character(
			self,
			direction,
			combat.speed_multiplier(),
			delta
		)

	attack_system.update(
		self,
		combat,
		facing,
		stats
	)

	character_visual.update_visual(
		velocity.length(),
		movement.move_speed,
		combat.visual_state(),
		combat.state_progress(),
		combat.is_guarding(),
		delta
	)

	character_visual.rotation = (
		facing.angle()
		+ reaction.rotation_offset()
	)

	character_visual.scale = reaction.visual_scale()
	character_visual.modulate = reaction.visual_tint()

	defense.tick(delta)

func receive_damage(info: DamageInfo) -> bool:
	return defense.receive_damage(info, facing)

func current_health() -> float:
	return defense.current_health()

func maximum_health() -> float:
	return defense.maximum_health()

func _movement_input() -> Vector2:
	var keyboard: Vector2 = Input.get_vector(
		"move_left",
		"move_right",
		"move_up",
		"move_down"
	)

	if (
		GameInput.move_vector.length_squared()
		> keyboard.length_squared()
	):
		return GameInput.move_vector

	return keyboard