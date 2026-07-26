extends Label

var run_stats: Node
var animation: Tween


func _ready() -> void:
	modulate.a = 1.0

	call_deferred(
		"_bind_run_stats"
	)


func _process(_delta: float) -> void:
	if (
		run_stats == null
		or not is_instance_valid(run_stats)
	):
		_bind_run_stats()


func _bind_run_stats() -> void:
	var found: Node = (
		get_tree().get_first_node_in_group(
			"run_stats"
		)
	)

	if found == null:
		return

	if run_stats == found:
		return

	run_stats = found

	_connect_run_signal(
		&"run_armed",
		&"_on_run_armed"
	)

	_connect_run_signal(
		&"run_started",
		&"_on_run_started"
	)

	_connect_run_signal(
		&"run_ended",
		&"_on_run_ended"
	)

	if bool(run_stats.get("running")):
		visible = false
	else:
		_on_run_armed()


func _connect_run_signal(
	signal_name: StringName,
	method_name: StringName
) -> void:
	var target_callable := Callable(
		self,
		method_name
	)

	if run_stats.is_connected(
		signal_name,
		target_callable
	):
		return

	run_stats.connect(
		signal_name,
		target_callable
	)


func _on_run_armed() -> void:
	_stop_animation()

	text = (
		"SAFE ZONE\n"
		+ "LEAVE THE CIRCLE TO BEGIN"
	)

	visible = true
	scale = Vector2.ONE
	modulate = Color(
		0.72,
		1.0,
		0.79,
		1.0
	)


func _on_run_started() -> void:
	_stop_animation()

	text = "RUN STARTED"
	visible = true

	pivot_offset = size * 0.5
	scale = Vector2(0.78, 0.78)

	modulate = Color(
		1.0,
		0.76,
		0.32,
		1.0
	)

	animation = create_tween()

	animation.set_trans(
		Tween.TRANS_BACK
	)

	animation.set_ease(
		Tween.EASE_OUT
	)

	animation.tween_property(
		self,
		"scale",
		Vector2.ONE * 1.10,
		0.16
	)

	animation.tween_property(
		self,
		"scale",
		Vector2.ONE,
		0.10
	)

	animation.tween_interval(0.65)

	animation.tween_property(
		self,
		"modulate:a",
		0.0,
		0.28
	)

	animation.tween_callback(
		Callable(
			self,
			"_hide_prompt"
		)
	)


func _on_run_ended(
	_kills: int,
	_elapsed_time: float
) -> void:
	_stop_animation()

	text = (
		"FALLEN\n"
		+ "RETURNING TO THE SAFE ZONE"
	)

	visible = true
	scale = Vector2.ONE

	modulate = Color(
		1.0,
		0.38,
		0.34,
		1.0
	)


func _stop_animation() -> void:
	if (
		animation != null
		and animation.is_valid()
	):
		animation.kill()

	animation = null


func _hide_prompt() -> void:
	visible = false