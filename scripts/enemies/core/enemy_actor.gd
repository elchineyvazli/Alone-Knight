class_name EnemyActor
extends CharacterBody2D

@onready var health: Health = $Health
@onready var hurtbox: Hurtbox = $Hurtbox
@onready var visual: EnemyVisual = $Visual
@onready var health_bar: Node2D = $HealthBar

var definition: EnemyDefinition
var dead := false
var dead_until := 0.0
var ai: EnemyAI
var reaction := EnemyDamageReaction.new()


func configure_kind(kind: int) -> void:
	definition = EnemyCatalog.create(kind)


func _ready() -> void:
	if definition == null:
		definition = EnemyCatalog.create(EnemyKind.SWORDSMAN)
	ai = EnemyActorBootstrap.setup(
		self, definition, health, hurtbox, visual, health_bar
	)


func _physics_process(delta: float) -> void:
	EnemyActorMotion.tick(
		self, delta, dead, dead_until, ai, reaction, visual
	)


func receive_damage(info: DamageInfo) -> bool:
	if dead:
		return false
	var resolved := EnemyResistance.resolve(info, definition)
	return health.apply_damage(resolved)


func can_attack() -> bool:
	return not dead and reaction.can_act()


func enemy_kind() -> int:
	return definition.kind


func _on_health_changed(
	current_value: float,
	maximum_value: float
) -> void:
	health_bar.call(
		"set_ratio",
		current_value / maxf(maximum_value, 1.0)
	)


func _on_damaged(info: DamageInfo) -> void:
	if dead:
		return
	reaction.receive(info, ai, visual)


func _on_depleted(info: DamageInfo) -> void:
	if dead:
		return
	dead = true
	dead_until = EnemyActorDeath.handle(
		self, info, definition, ai, reaction, visual, hurtbox
	)
