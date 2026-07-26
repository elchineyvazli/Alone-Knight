extends Node
signal save_loaded
signal save_changed
signal save_written
signal equipment_changed(slot: StringName, item_id: StringName)
const SAVE_PATH: String = "user://alone_knight_save.cfg"
const SAVE_VERSION: int = 2
const AUTOSAVE_DELAY: float = 1.5
const CAPTAIN_KIND: int = 4
var level: int = 1
var current_xp: int = 0
var lifetime_kills: int = 0
var best_run_kills: int = 0
var best_survival_time: float = 0.0
var captain_kills: int = 0
var total_runs: int = 0
var equipped_weapon: StringName = &"knight_sword"
var equipped_shield: StringName = &"round_shield"
var equipped_armor: StringName = &"scout_armor"
var equipped_helmet: StringName = &"open_helm"
var equipped_cape: StringName = &"no_cape"
var _dirty: bool = false
var _save_timer: float = 0.0
func _ready() -> void:
	load_save()
func _process(delta: float) -> void:
	if not _dirty:
		return
	_save_timer -= delta
	if _save_timer <= 0.0:
		save_now()
func update_progression(
	new_level: int,
	new_xp: int
) -> void:
	var safe_level: int = maxi(new_level, 1)
	var safe_xp: int = maxi(new_xp, 0)
	if level == safe_level and current_xp == safe_xp:
		return
	level = safe_level
	current_xp = safe_xp
	_mark_dirty()
	save_changed.emit()
func record_kill(enemy_kind: int) -> void:
	lifetime_kills += 1
	if enemy_kind == CAPTAIN_KIND:
		captain_kills += 1
	_mark_dirty()
	save_changed.emit()
func record_run_result(
	run_kills: int,
	run_time: float
) -> void:
	total_runs += 1
	best_run_kills = maxi(best_run_kills, run_kills)
	best_survival_time = maxf(best_survival_time, run_time)
	_mark_dirty(0.0)
	save_changed.emit()
	save_now()
func equip_item(
	slot: StringName,
	item_id: StringName
) -> bool:
	var item: EquipmentItem = EquipmentCatalog.find(item_id)
	if item == null or item.slot != slot:
		return false
	if level < item.unlock_level:
		return false
	_set_equipped_id(slot, item_id)
	_mark_dirty(0.0)
	equipment_changed.emit(slot, item_id)
	save_changed.emit()
	save_now()
	return true
func equipped_id(slot: StringName) -> StringName:
	match slot:
		EquipmentSlot.WEAPON:
			return equipped_weapon
		EquipmentSlot.SHIELD:
			return equipped_shield
		EquipmentSlot.ARMOR:
			return equipped_armor
		EquipmentSlot.HELMET:
			return equipped_helmet
		EquipmentSlot.CAPE:
			return equipped_cape
		_:
			return EquipmentSlot.default_item(slot)
func load_save() -> void:
	var error: Error = SaveStorage.load_into(
		SAVE_PATH,
		self
	)
	if error != OK and error != ERR_FILE_NOT_FOUND:
		push_warning(
			"Save file could not be loaded. Error: %s" % error
		)
	_dirty = false
	_save_timer = 0.0
	save_loaded.emit()
	save_changed.emit()
func save_now() -> void:
	var error: Error = SaveStorage.save_from(
		SAVE_PATH,
		self,
		SAVE_VERSION
	)
	if error != OK:
		push_error(
			"Save file could not be written. Error: %s" % error
		)
		_save_timer = AUTOSAVE_DELAY
		return
	_dirty = false
	_save_timer = 0.0
	save_written.emit()
func reset_all() -> void:
	level = 1
	current_xp = 0
	lifetime_kills = 0
	best_run_kills = 0
	best_survival_time = 0.0
	captain_kills = 0
	total_runs = 0
	RankStorage.clear_all()
	for slot: StringName in EquipmentSlot.all():
		_set_equipped_id(
			slot,
			EquipmentSlot.default_item(slot)
		)
	_dirty = true
	save_changed.emit()
	save_now()
func _set_equipped_id(
	slot: StringName,
	item_id: StringName
) -> void:
	match slot:
		EquipmentSlot.WEAPON:
			equipped_weapon = item_id
		EquipmentSlot.SHIELD:
			equipped_shield = item_id
		EquipmentSlot.ARMOR:
			equipped_armor = item_id
		EquipmentSlot.HELMET:
			equipped_helmet = item_id
		EquipmentSlot.CAPE:
			equipped_cape = item_id
func _mark_dirty(
	delay: float = AUTOSAVE_DELAY
) -> void:
	if not _dirty:
		_save_timer = maxf(delay, 0.0)
	else:
		_save_timer = minf(
			_save_timer,
			maxf(delay, 0.0)
		)
	_dirty = true
func _exit_tree() -> void:
	if _dirty:
		save_now()