class_name SettingsStorage
extends RefCounted

const SECTION: String = "settings"


static func load_payload(path: String) -> Dictionary:
	var config := ConfigFile.new()
	var error: Error = config.load(path)

	if error != OK:
		return {
			"error": error,
			"payload": {}
		}

	return {
		"error": OK,
		"payload": config.get_value(
			SECTION,
			"payload",
			{}
		)
	}


static func save_payload(
	path: String,
	payload: Dictionary
) -> Error:
	var config := ConfigFile.new()

	config.set_value(
		SECTION,
		"payload",
		payload
	)

	return config.save(path)