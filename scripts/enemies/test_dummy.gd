extends CharacterBody2D

@onready var health: Health = $Health
@onready var hurtbox: Hurtbox = $Hurtbox
@onready var visual: Node2D = $Visual
@onready var health_bar: Node2D = $HealthBar

var dead_until: float = 0.0
var dead: bool = false

var attack: TestDummyAttack
var surround: EnemySurroundAgent
var separation: EnemySeparation

var reaction: EnemyDamageReaction = (
	EnemyDamageReaction.new()
)

func _ready() -> void:
	hurtbox.bind(self, health)

	health.changed.connect(_on_health_changed)
	health.damaged.connect(_on_damaged)
	health.depleted.connect(_on_depleted)

	health_bar.call(
		"set_ratio",
		health.ratio()
	)

	surround = EnemySurroundAgent.new()
	surround.name = "SurroundAgent"
	add_child(surround)
	surround.configure(self)

	separation = EnemySeparation.new()

	attack = TestDummyAttack.new()
	attack.name = "Attack"
	add_child(attack)

	attack.configure(
		self,
		visual,
		surround,
		separation
	)

func _physics_process(delta: float) -> void:
	if dead:
		var now: float = (
			Time.get_ticks_msec() / 1000.0
		)

		if now >= dead_until:
			queue_free()

		return

	reaction.tick(delta, visual)

	if reaction.owns_motion():
		velocity = reaction.motion_velocity()
		move_and_slide()

		visual.call(
			"update_locomotion",
			0.0,
			attack.maximum_move_speed(),
			delta
		)

		return

	var desired_velocity: Vector2 = attack.tick(delta)

	velocity = (
		desired_velocity
		+ reaction.motion_velocity()
	)

	move_and_slide()

	visual.call(
		"update_locomotion",
		velocity.length(),
		attack.maximum_move_speed(),
		delta
	)

func can_attack() -> bool:
	return (
		not dead
		and reaction.can_act()
	)

func _on_health_changed(
	current_value: float,
	maximum_value: float
) -> void:
	health_bar.call(
		"set_ratio",
		current_value / maxf(maximum_value, 1.0)
	)

func _on_damaged(info: DamageInfo) -> void:
	reaction.receive(
		info,
		attack,
		visual
	)

func _on_depleted(_info: DamageInfo) -> void:
	dead = true
	dead_until = (
		Time.get_ticks_msec() / 1000.0
		+ 0.65
	)

	attack.cancel(2.0)
	reaction.reset(visual)

	visible = false
	collision_layer = 0
	collision_mask = 0
	hurtbox.set_active(false)