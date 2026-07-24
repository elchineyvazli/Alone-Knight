extends Label

var player: CharacterBody2D

func _ready() -> void:
	player = get_tree().get_first_node_in_group(
		"player"
	) as CharacterBody2D

func _process(_delta: float) -> void:
	if player == null:
		return

	var combat: PlayerCombat = (
		player.get_node("Combat") as PlayerCombat
	)

	var current_hp: float = player.call(
		"current_health"
	)
	var maximum_hp: float = player.call(
		"maximum_health"
	)

	text = "STATE: %s\nSPEED: %d\nHP: %d / %d" % [
		combat.current_state_name(),
		int(player.velocity.length()),
		int(current_hp),
		int(maximum_hp)
	]
