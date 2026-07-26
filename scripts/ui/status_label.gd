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

	var current_hp: float = float(
		player.call("current_health")
	)

	var maximum_hp: float = float(
		player.call("maximum_health")
	)

	var berserk_percent: int = int(
		float(player.call("berserk_ratio"))
		* 100.0
	)

	text = (
		"STATE: %s\n"
		+ "SPEED: %d\n"
		+ "HP: %d / %d\n"
		+ "BERSERK: %d%%"
	) % [
		combat.current_state_name(),
		int(player.velocity.length()),
		int(current_hp),
		int(maximum_hp),
		berserk_percent
	]
