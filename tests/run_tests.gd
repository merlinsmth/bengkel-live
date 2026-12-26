extends SceneTree

const Validator = preload("res://scripts/core/event_validator.gd")
const Deduplicator = preload("res://scripts/core/event_deduplicator.gd")
const Processor = preload("res://scripts/core/event_processor.gd")

var _failures := 0

func _initialize() -> void:
	_test_valid_envelope()
	_test_invalid_envelope_does_not_reserve_id()
	_test_duplicate_submission()
	_test_disallowed_source()
	_test_fifo_processor()
	if _failures == 0:
		print("PASS: all BENGKEL LIVE core tests")
		quit(0)
	else:
		push_error("FAIL: %d test(s) failed" % _failures)
		quit(1)

func _test_valid_envelope() -> void:
	var result := Validator.validate_vehicle_arrival(_event("evt_test_1"))
	_check(result.accepted, "valid canonical vehicle_arrival is accepted")

func _test_invalid_envelope_does_not_reserve_id() -> void:
	var processor = Processor.new()
	var invalid := _event("evt_reused")
	invalid.erase("payload")
	var first := processor.submit(invalid)
	var second := processor.submit(_event("evt_reused"))
	_check(not first.accepted and second.accepted, "invalid event does not reserve event_id")
	processor.free()

func _test_duplicate_submission() -> void:
	var processor = Processor.new()
	var first := processor.submit(_event("evt_duplicate"))
	var second := processor.submit(_event("evt_duplicate"))
	_check(first.accepted and not second.accepted and second.duplicate, "duplicate event_id creates no second FIFO job")
	processor.free()

func _test_disallowed_source() -> void:
	var event := _event("evt_bad_source")
	event.source = "tiktok_connector"
	var result := Validator.validate_vehicle_arrival(event)
	_check(not result.accepted, "reserved tiktok_connector source is rejected")

func _test_fifo_processor() -> void:
	var processor = Processor.new()
	var received: Array[String] = []
	processor.event_ready.connect(func(event: Dictionary): received.append(String(event.event_id)))
	processor.submit(_event("evt_A", 300))
	processor.submit(_event("evt_B", 100))
	_check(received == ["evt_A"], "FIFO dispatches first accepted event only")
	processor.finish_current()
	_check(received == ["evt_A", "evt_B"], "FIFO follows acceptance order, not timestamp")
	processor.free()

func _event(event_id: String, timestamp: int = 1000) -> Dictionary:
	return {
		"schema_version": "1.0",
		"event_id": event_id,
		"event_type": "vehicle_arrival",
		"timestamp": timestamp,
		"source": "simulation",
		"payload": {
			"vehicle_id": "placeholder_sedan",
			"viewer_id": "test_viewer",
			"display_name_raw": "Test Viewer",
			"display_name_safe": "Test Viewer"
		}
	}

func _check(condition: bool, description: String) -> void:
	if condition:
		print("PASS: %s" % description)
	else:
		_failures += 1
		push_error("FAIL: %s" % description)
