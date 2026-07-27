class_name GoogleAccountService
extends RefCounted

signal account_changed(data: Dictionary)
signal auth_failed(code: String, message: String)

const PLUGIN_NAME := "GoogleAuth"

var account: Dictionary
var _plugin: Object
var _account_callback: Callable
var _error_callback: Callable


func _init() -> void:
	account = _guest_account(false)
	if not Engine.has_singleton(PLUGIN_NAME):
		return
	_plugin = Engine.get_singleton(PLUGIN_NAME)
	_account_callback = Callable(self, "_on_account_changed")
	_error_callback = Callable(self, "_on_auth_failed")
	if not _plugin.is_connected("account_changed", _account_callback):
		_plugin.connect("account_changed", _account_callback)
	if not _plugin.is_connected("auth_failed", _error_callback):
		_plugin.connect("auth_failed", _error_callback)


func close() -> void:
	if _plugin == null:
		return
	if _plugin.is_connected("account_changed", _account_callback):
		_plugin.disconnect("account_changed", _account_callback)
	if _plugin.is_connected("auth_failed", _error_callback):
		_plugin.disconnect("auth_failed", _error_callback)
	_plugin = null


func available() -> bool:
	return _plugin != null


func signed_in() -> bool:
	return bool(account.get("signed_in", false))


func refresh() -> void:
	if available():
		_plugin.refreshAccount()
	else:
		account = _guest_account(false)
		account_changed.emit(account)


func sign_in() -> void:
	if available():
		_plugin.signIn()


func sign_out() -> void:
	if available():
		_plugin.signOut()


func _on_account_changed(
	display_name: String,
	email: String,
	photo_url: String,
	uid: String,
	email_verified: bool,
	signed: bool
) -> void:
	account = {
		"available": true,
		"signed_in": signed,
		"display_name": display_name,
		"email": email,
		"photo_url": photo_url,
		"uid": uid,
		"email_verified": email_verified
	}
	account_changed.emit(account)


func _on_auth_failed(code: String, message: String) -> void:
	auth_failed.emit(code, message)


static func _guest_account(is_available: bool) -> Dictionary:
	return {
		"available": is_available,
		"signed_in": false,
		"display_name": "",
		"email": "",
		"photo_url": "",
		"uid": "",
		"email_verified": false
	}
	