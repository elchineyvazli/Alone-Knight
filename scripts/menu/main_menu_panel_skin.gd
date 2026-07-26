extends PanelContainer

@export var accent: bool = false
@export var strong: bool = false


func _ready() -> void:
	add_theme_stylebox_override(
		"panel",
		UiStyleFactory.panel(
			accent,
			strong
		)
	)