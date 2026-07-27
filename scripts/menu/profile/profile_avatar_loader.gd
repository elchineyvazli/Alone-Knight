class_name ProfileAvatarLoader
extends RefCounted

signal loaded(texture: Texture2D)
signal failed(message: String)

var request: HTTPRequest
var active_url := ""
var cache: Dictionary = {}


func configure(request_node: HTTPRequest) -> void:
	request = request_node
	request.request_completed.connect(_on_request_completed)


func load_url(raw_url: String) -> void:
	var url := _normalized_url(raw_url)
	if url.is_empty():
		failed.emit("PROFILE PHOTO URL IS EMPTY")
		return
	if cache.has(url):
		loaded.emit(cache[url])
		return
	if request.get_http_client_status() != HTTPClient.STATUS_DISCONNECTED:
		request.cancel_request()
	active_url = url
	var headers := [
		"Accept: image/jpeg,image/png,image/webp",
		"Cache-Control: no-cache"
	]
	var error := request.request(url, headers)
	if error != OK:
		failed.emit("PROFILE PHOTO REQUEST FAILED")


func _on_request_completed(
	result: int,
	response_code: int,
	_headers: PackedStringArray,
	body: PackedByteArray
) -> void:
	if result != HTTPRequest.RESULT_SUCCESS:
		failed.emit("PROFILE PHOTO NETWORK ERROR")
		return
	if response_code < 200 or response_code >= 300:
		failed.emit("PROFILE PHOTO HTTP %d" % response_code)
		return
	var image := _decode_image(body)
	if image == null:
		failed.emit("PROFILE PHOTO FORMAT IS UNSUPPORTED")
		return
	var texture := ImageTexture.create_from_image(image)
	cache[active_url] = texture
	loaded.emit(texture)


func _decode_image(body: PackedByteArray) -> Image:
	if body.is_empty():
		return null
	var image := Image.new()
	var error := image.load_jpg_from_buffer(body)
	if error != OK:
		error = image.load_png_from_buffer(body)
	if error != OK:
		error = image.load_webp_from_buffer(body)
	return image if error == OK else null


func _normalized_url(url: String) -> String:
	var clean := url.strip_edges()
	if clean.is_empty() or not clean.begins_with("https://"):
		return ""
	if "googleusercontent.com" not in clean:
		return clean
	var query_marker := clean.find("?sz=")
	if query_marker >= 0:
		return clean.left(query_marker) + "?sz=256"
	var size_marker := clean.rfind("=")
	if size_marker > clean.rfind("/"):
		return clean.left(size_marker) + "=s256-c"
	return clean + "=s256-c"
