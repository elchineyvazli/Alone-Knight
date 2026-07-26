extends Control

@onready var joystick: Control = $Joystick
@onready var attack: Button = $Attack
@onready var guard: Button = $Guard
@onready var meter: Control = $BerserkMeter
@onready var berserk: Button = $Berserk


func _ready() -> void:
	var refresh := Callable(
		self,
		"_apply_layout"
	)

	if not GameSettings.is_connected(
		"settings_changed",
		refresh
	):
		GameSettings.connect(
			"settings_changed",
			refresh
		)

	_apply_layout()


func _apply_layout() -> void:
	if GameSettings.left_handed:
		_place_right(joystick, -210.0, -210.0, -30.0, -30.0)
		_place_left(attack, 28.0, -154.0, 154.0, -28.0)
		_place_left(guard, 174.0, -132.0, 292.0, -34.0)
		_place_left(meter, 56.0, -292.0, 224.0, -258.0)
		_place_left(berserk, 70.0, -250.0, 210.0, -170.0)
		return

	_place_left(joystick, 30.0, -210.0, 210.0, -30.0)
	_place_right(attack, -154.0, -154.0, -28.0, -28.0)
	_place_right(guard, -292.0, -132.0, -174.0, -34.0)
	_place_right(meter, -224.0, -292.0, -56.0, -258.0)
	_place_right(berserk, -210.0, -250.0, -70.0, -170.0)


func _place_left(
	control: Control,
	left: float,
	top: float,
	right: float,
	bottom: float
) -> void:
	control.anchor_left = 0.0
	control.anchor_right = 0.0
	control.anchor_top = 1.0
	control.anchor_bottom = 1.0
	control.offset_left = left
	control.offset_top = top
	control.offset_right = right
	control.offset_bottom = bottom


func _place_right(
	control: Control,
	left: float,
	top: float,
	right: float,
	bottom: float
) -> void:
	control.anchor_left = 1.0
	control.anchor_right = 1.0
	control.anchor_top = 1.0
	control.anchor_bottom = 1.0
	control.offset_left = left
	control.offset_top = top
	control.offset_right = right
	control.offset_bottom = bottom