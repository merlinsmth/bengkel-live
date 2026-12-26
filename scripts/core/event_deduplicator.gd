class_name EventDeduplicator
extends RefCounted

# Prototype-local duplicate protection. No TTL, eviction, capacity, persistence,
# or cross-session guarantee is defined by this implementation.
var _seen_event_ids: Dictionary = {}

func is_duplicate(event_id: String) -> bool:
	return _seen_event_ids.has(event_id)

func remember(event_id: String) -> void:
	_seen_event_ids[event_id] = true
