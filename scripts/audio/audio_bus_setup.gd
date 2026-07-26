class_name AudioBusSetup
extends RefCounted

const CHILD_BUSES: Array[StringName] = [
	&"Music",
	&"SFX",
	&"UI"
]


static func ensure() -> void:
	for bus_name: StringName in CHILD_BUSES:
		_ensure_bus(bus_name)


static func _ensure_bus(bus_name: StringName) -> void:
	var index: int = AudioServer.get_bus_index(
		String(bus_name)
	)

	if index < 0:
		AudioServer.add_bus()
		index = AudioServer.bus_count - 1
		AudioServer.set_bus_name(
			index,
			String(bus_name)
		)

	AudioServer.set_bus_send(
		index,
		"Master"
	)