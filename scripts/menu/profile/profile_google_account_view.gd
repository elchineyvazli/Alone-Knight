class_name ProfileGoogleAccountView
extends Control

signal action_requested

@onready var card: ProfileAccountCard = $Card
@onready var avatar_frame: ProfileAvatarFrame = $AvatarFrame
@onready var avatar: TextureRect = $Avatar
@onready var initials: Label = $Initials
@onready var name_label: Label = $DisplayName
@onready var email_label: Label = $Email
@onready var state_label: Label = $State
@onready var action_button: Button = $GoogleSignIn

var linked := false
var bridge_available := false


func _ready() -> void:
	action_button.pressed.connect(_on_action_pressed)


func _on_action_pressed() -> void:
	action_requested.emit()


func set_account(data: Dictionary) -> void:
	linked = bool(data.get("signed_in", false))
	bridge_available = bool(data.get("available", false))
	var display_name := String(data.get("display_name", ""))
	var email := String(data.get("email", ""))
	name_label.text = display_name if linked else "GUEST WARRIOR"
	email_label.text = email if linked else "NO GOOGLE IDENTITY LINKED"
	state_label.text = _state_text(data)
	action_button.disabled = not bridge_available
	action_button.text = (
		"SIGN OUT\nGOOGLE"
		if linked
		else "LINK GOOGLE\nIDENTITY"
	)
	initials.text = _initials(name_label.text)
	card.set_linked(linked)
	avatar_frame.set_state(linked, false, avatar.texture != null)
	if not linked:
		set_avatar(null)


func set_busy(value: bool) -> void:
	action_button.disabled = value or not bridge_available
	if value:
		action_button.text = "CONTACTING\nGOOGLE"


func set_photo_loading(value: bool) -> void:
	avatar.visible = false
	initials.visible = true
	avatar_frame.set_state(linked, value, false)


func set_error(message: String) -> void:
	set_busy(false)
	state_label.text = message.to_upper().left(42)


func set_avatar(texture: Texture2D) -> void:
	avatar.texture = texture
	avatar.visible = texture != null
	initials.visible = texture == null
	avatar_frame.set_state(linked, false, texture != null)
	set_busy(false)


func use_initials_fallback() -> void:
	set_avatar(null)
	if linked:
		state_label.text = "IDENTITY VERIFIED / PHOTO FALLBACK"


func _state_text(data: Dictionary) -> String:
	if not bridge_available:
		return "ANDROID ACCOUNT BRIDGE UNAVAILABLE"
	if not linked:
		return "LOCAL ARCHIVE ONLY"
	if bool(data.get("email_verified", false)):
		return "FIREBASE IDENTITY VERIFIED"
	return "GOOGLE IDENTITY LINKED"


func _initials(value: String) -> String:
	var words := value.strip_edges().split(" ", false)
	if words.is_empty():
		return "AK"
	var result := String(words[0]).left(1)
	if words.size() > 1:
		result += String(words[-1]).left(1)
	return result.to_upper()
