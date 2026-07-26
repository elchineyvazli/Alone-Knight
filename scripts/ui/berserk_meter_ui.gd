extends Control

@onready var bar: ProgressBar = $Bar
@onready var label: Label = $Label

var player: Node


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	_setup_styles()
	_find_player()


func _process(_delta: float) -> void:
	if player == null or not is_instance_valid(player):
		_find_player()

	if player == null:
		bar.value = 0.0
		label.text = "BERSERK 0%"
		return

	var ratio: float = float(
		player.call("berserk_ratio")
	)

	var ready: bool = bool(
		player.call("berserk_ready")
	)

	bar.value = ratio * 100.0

	if ready:
		label.text = "BERSERK READY"
		modulate = Color(
			1.0,
			0.88,
			0.50,
			1.0
		)
	else:
		label.text = "BERSERK %d%%" % int(
			ratio * 100.0
		)

		modulate = Color.WHITE


func _setup_styles() -> void:
	bar.min_value = 0.0
	bar.max_value = 100.0
	bar.show_percentage = false

	var background := StyleBoxFlat.new()
	background.bg_color = Color(
		0.04,
		0.045,
		0.055,
		0.90
	)
	background.corner_radius_top_left = 8
	background.corner_radius_top_right = 8
	background.corner_radius_bottom_left = 8
	background.corner_radius_bottom_right = 8

	var fill := StyleBoxFlat.new()
	fill.bg_color = Color(
		0.75,
		0.13,
		0.08,
		1.0
	)
	fill.corner_radius_top_left = 7
	fill.corner_radius_top_right = 7
	fill.corner_radius_bottom_left = 7
	fill.corner_radius_bottom_right = 7

	bar.add_theme_stylebox_override(
		"background",
		background
	)
	bar.add_theme_stylebox_override(
		"fill",
		fill
	)


func _find_player() -> void:
	player = get_tree().get_first_node_in_group(
		"player"
	)