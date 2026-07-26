class_name PlayerRuntimeBuilder
extends RefCounted


static func build(
	player: CharacterBody2D,
	movement: PlayerMovement,
	combat: PlayerCombat,
	stats: PlayerStats,
	character_visual: Node2D
) -> Dictionary:
	var meter := BerserkMeter.new()
	meter.name = "BerserkMeter"
	player.add_child(meter)
	meter.configure(stats.berserk_meter_maximum)

	movement.configure(stats)
	combat.configure(stats, meter)

	var attack := PlayerAttack.new()
	attack.name = "AttackSystem"
	player.add_child(attack)

	var defense := PlayerDefense.new()
	defense.name = "Defense"
	player.add_child(defense)

	defense.configure(
		player,
		combat,
		stats,
		character_visual
	)

	defense.player_depleted.connect(
		Callable(
			player,
			"_on_player_depleted"
		)
	)

	var reaction := PlayerReaction.new()
	reaction.name = "Reaction"
	player.add_child(reaction)

	reaction.configure(
		player,
		combat,
		defense,
		stats,
		character_visual
	)

	var cries: BattleCryController = null

	if GameSettings.battle_cries_enabled:
		cries = BattleCryController.new()
		cries.name = "BattleCries"
		player.add_child(cries)
		cries.configure(player)

	var bleeding: PlayerBleeding = null

	if GameSettings.blood_effects_enabled:
		bleeding = PlayerBleeding.new()
		bleeding.name = "Bleeding"
		player.add_child(bleeding)

		bleeding.configure(
			player,
			defense
		)

	var pickup := PlayerPickupReceiver.new()
	pickup.name = "PickupReceiver"
	player.add_child(pickup)

	pickup.configure(
		player,
		defense,
		meter
	)

	return {
		"berserk_meter": meter,
		"attack_system": attack,
		"defense": defense,
		"reaction": reaction,
		"battle_cries": cries,
		"bleeding": bleeding,
		"pickup_receiver": pickup
	}