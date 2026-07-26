class_name EnemyActor
extends CharacterBody2D

@onready var health: Health = $Health
@onready var hurtbox: Hurtbox = $Hurtbox
@onready var visual: EnemyVisual = $Visual
@onready var health_bar: Node2D = $HealthBar

var definition: EnemyDefinition

var dead: bool = false
var dead_until: float = 0.0

var surround: EnemySurroundAgent
var separation: EnemySeparation
var ai: EnemyAI

var reaction := EnemyDamageReaction.new()
var challenge: CaptainChallenge


func configure_kind(kind: int) -> void:
	definition = EnemyCatalog.create(kind)


func _ready() -> void:
	if definition == null:
		definition = EnemyCatalog.create(
			EnemyKind.SWORDSMAN
		)

	hurtbox.bind(
		self,
		health
	)

	health.changed.connect(
		_on_health_changed
	)

	health.damaged.connect(
		_on_damaged
	)

	health.depleted.connect(
		_on_depleted
	)

	EnemyActorSetup.apply(
		self,
		definition,
		health,
		hurtbox,
		visual,
		health_bar
	)

	_create_surround_system()
	_create_ai()
	_create_captain_challenge()


func _physics_process(delta: float) -> void:
	if dead:
		_process_death()
		return

	reaction.tick(
		delta,
		visual
	)

	if reaction.owns_motion():
		_apply_reaction_motion(delta)
		return

	velocity = (
		ai.tick(delta)
		+ reaction.motion_velocity()
	)

	move_and_slide()

	visual.update_locomotion(
		velocity.length(),
		ai.maximum_move_speed(),
		delta
	)


func _create_surround_system() -> void:
	surround = EnemySurroundAgent.new()
	surround.name = "SurroundAgent"
	add_child(surround)

	surround.configure(self)
	separation = EnemySeparation.new()


func _create_ai() -> void:
	ai = EnemyAI.new()
	ai.name = "EnemyAI"
	add_child(ai)

	ai.configure(
		self,
		visual,
		definition,
		surround,
		separation
	)


func _create_captain_challenge() -> void:
	if not definition.captain:
		return

	challenge = CaptainChallenge.new()
	challenge.name = "CaptainChallenge"
	add_child(challenge)

	challenge.configure(self)


func _process_death() -> void:
	var now: float = (
		Time.get_ticks_msec()
		/ 1000.0
	)

	if now >= dead_until:
		queue_free()


func _apply_reaction_motion(delta: float) -> void:
	velocity = reaction.motion_velocity()
	move_and_slide()

	visual.update_locomotion(
		0.0,
		ai.maximum_move_speed(),
		delta
	)


func receive_damage(info: DamageInfo) -> bool:
	if dead:
		return false

	var resolved: DamageInfo = EnemyResistance.resolve(
		info,
		definition
	)

	return health.apply_damage(resolved)


func can_attack() -> bool:
	return (
		not dead
		and reaction.can_act()
	)


func enemy_kind() -> int:
	return definition.kind


func _on_health_changed(
	current_value: float,
	maximum_value: float
) -> void:
	health_bar.call(
		"set_ratio",
		current_value / maxf(
			maximum_value,
			1.0
		)
	)


func _on_damaged(info: DamageInfo) -> void:
	reaction.receive(
		info,
		ai,
		visual
	)


func _on_depleted(info: DamageInfo) -> void:
	EnemyBerserkReward.grant(
		definition,
		info
	)

	RunKillReporter.report(
		self,
		info,
		definition.kind
	)

	EnemyXpReward.grant(
		self,
		info,
		definition.kind
	)

	EnemyDropSpawner.spawn_for_enemy(
		self,
		definition.kind,
		global_position
	)

	dead = true

	dead_until = (
		Time.get_ticks_msec()
		/ 1000.0
		+ 0.65
	)

	ai.cancel(2.0)
	reaction.reset(visual)

	visible = false
	collision_layer = 0
	collision_mask = 0
	hurtbox.set_active(false)
	EnemyBerserkReward.grant(
		definition,
		info
	)

	RunKillReporter.report(
		self,
		info,
		definition.kind
	)

	EnemyDropSpawner.spawn_for_enemy(
		self,
		definition.kind,
		global_position
	)

	dead = true

	dead_until = (
		Time.get_ticks_msec()
		/ 1000.0
		+ 0.65
	)

	ai.cancel(2.0)
	reaction.reset(visual)

	visible = false
	collision_layer = 0
	collision_mask = 0
	hurtbox.set_active(false)
	EnemyBerserkReward.grant(
		definition,
		info
	)

	EnemyDropSpawner.spawn_for_enemy(
		self,
		definition.kind,
		global_position
	)

	dead = true

	dead_until = (
		Time.get_ticks_msec()
		/ 1000.0
		+ 0.65
	)

	ai.cancel(2.0)
	reaction.reset(visual)

	visible = false
	collision_layer = 0
	collision_mask = 0
	hurtbox.set_active(false)