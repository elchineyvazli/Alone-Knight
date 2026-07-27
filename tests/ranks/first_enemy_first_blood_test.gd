extends SceneTree

const TEST_PATH := "user://test_first_blood_ranks.cfg"


func _init() -> void:
	RankStorage.use_test_path(TEST_PATH)
	RankStorage.clear_all()
	_test_first_enemy_unlock()
	_test_popup_queue_once()
	_test_death_pipeline_once()
	RankStorage.clear_all()
	RankStorage.reset_path()
	print("FIRST BLOOD contract passed")
	quit()


func _test_first_enemy_unlock() -> void:
	assert(RankStorage.sync_progress(0, 0).is_empty())
	var first := RankStorage.sync_progress(1, 0)
	assert(first.size() == 1)
	assert(first[0] == RankCatalog.FIRST_BLOOD)
	assert(RankStorage.sync_progress(1, 0).is_empty())
	assert(RankStorage.sync_progress(2, 0).is_empty())
	var stored := RankStorage.load_unlocked()
	assert(stored.count(String(RankCatalog.FIRST_BLOOD)) == 1)


func _test_popup_queue_once() -> void:
	var queue := RankPopupQueue.new()
	var repeated: Array[StringName] = [
		RankCatalog.FIRST_BLOOD,
		RankCatalog.FIRST_BLOOD
	]
	queue.push_many(repeated)
	assert(queue.size() == 1)
	assert(queue.pop_next() == RankCatalog.FIRST_BLOOD)
	var repeated_again: Array[StringName] = [
		RankCatalog.FIRST_BLOOD
	]
	queue.push_many(repeated_again)
	assert(queue.is_empty())


func _test_death_pipeline_once() -> void:
	var path := "res://scripts/enemies/core/enemy_actor_death.gd"
	var source := FileAccess.get_file_as_string(path)
	assert(source.count("RunKillReporter.report(") == 1))
	assert(source.count("EnemyXpReward.grant(") == 1))
	assert(source.count("EnemyDropSpawner.spawn_for_enemy(") == 1))
	assert(source.count("EnemyBerserkReward.grant(") == 1))
