class_name ProfileGoogleAccountController
extends RefCounted

var service := GoogleAccountService.new()
var avatar_loader := ProfileAvatarLoader.new()
var view: ProfileGoogleAccountView


func configure(panel: ProfileGoogleAccountView) -> void:
	view = panel
	avatar_loader.configure(panel.get_node("AvatarRequest"))
	avatar_loader.loaded.connect(_on_avatar_loaded)
	avatar_loader.failed.connect(_on_avatar_failed)
	service.account_changed.connect(_on_account_changed)
	service.auth_failed.connect(_on_auth_failed)
	view.action_requested.connect(_on_action_requested)
	service.refresh()


func close() -> void:
	service.close()


func _on_action_requested() -> void:
	view.set_busy(true)
	if service.signed_in():
		service.sign_out()
	else:
		service.sign_in()


func _on_account_changed(data: Dictionary) -> void:
	view.set_account(data)
	var signed := bool(data.get("signed_in", false))
	var photo_url := String(data.get("photo_url", ""))
	if signed and not photo_url.is_empty():
		view.set_photo_loading(true)
		avatar_loader.load_url(photo_url)
	else:
		view.set_avatar(null)


func _on_avatar_loaded(texture: Texture2D) -> void:
	view.set_avatar(texture)


func _on_avatar_failed(_message: String) -> void:
	view.use_initials_fallback()


func _on_auth_failed(_code: String, message: String) -> void:
	view.set_error(message if not message.is_empty() else "SIGN-IN FAILED")
