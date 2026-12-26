class_name EventProcessor
extends Node

signal event_ready(event: Dictionary)
signal event_result(event_id: String, accepted: bool, reason: String)

var _pending_events: Array[Dictionary] = []
var _processing_current := false
var _deduplicator := EventDeduplicator.new()

func submit(event: Variant) -> Dictionary:
	var validation := EventValidator.validate_vehicle_arrival(event)
	if not validation.accepted:
		event_result.emit("", false, validation.reason)
		return validation

	var event_id := String(event["event_id"])
	if _deduplicator.is_duplicate(event_id):
		var duplicate_result := {"accepted": false, "duplicate": true, "reason": "Duplicate event_id ignored."}
		event_result.emit(event_id, false, duplicate_result.reason)
		return duplicate_result

	# Record only after validation and before admission, so repeated submissions
	# cannot create another FIFO job while the first is queued or being processed.
	_deduplicator.remember(event_id)
	_pending_events.push_back(event.duplicate(true))
	event_result.emit(event_id, true, "Accepted into normal FIFO.")
	_pump()
	return {"accepted": true, "reason": "Accepted into normal FIFO."}

func finish_current() -> void:
	if not _processing_current:
		return
	_processing_current = false
	_pump()

func _pump() -> void:
	if _processing_current or _pending_events.is_empty():
		return
	_processing_current = true
	var next_event: Dictionary = _pending_events.pop_front()
	event_ready.emit(next_event)

func pending_count() -> int:
	return _pending_events.size()
