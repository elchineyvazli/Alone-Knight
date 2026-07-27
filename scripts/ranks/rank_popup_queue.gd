class_name RankPopupQueue
extends RefCounted

var pending: Array[StringName] = []
var accepted: Dictionary = {}


func push_many(rank_ids: Array[StringName]) -> void:
	for rank_id: StringName in rank_ids:
		var key := String(rank_id)
		if accepted.has(key):
			continue
		accepted[key] = true
		pending.append(rank_id)


func pop_next() -> StringName:
	if pending.is_empty():
		return &""
	return pending.pop_front()


func is_empty() -> bool:
	return pending.is_empty()


func size() -> int:
	return pending.size()
