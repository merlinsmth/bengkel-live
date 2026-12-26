extends SceneTree

const Validator = preload("res://scripts/core/event_validator.gd")
const Processor = preload("res://scripts/core/event_processor.gd")
const VehicleActor = preload("res://scripts/vehicles/vehicle_actor.gd")

var _failures := 0

func _initialize() -> void:
	call_deferred("_run_tests")

func _run_tests() -> void:
	_test_valid_envelope()
	_test_invalid_envelope_does_not_reserve_id()
	_test_duplicate_submission()
	_test_disallowed_source()
	_test_fifo_processor()
	await _test_normal_vehicle_completion()
	await _test_failure_from_each_active_state()
	await _test_next_queued_vehicle_after_failure()
	if _failures == 0:
		print("PASS: all BENGKEL LIVE core and lifecycle tests")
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

func _test_normal_vehicle_completion() -> void:
	var actor = VehicleActor.new()
	root.add_child(actor)
	var finished: Array[String] = []
	var session_active_at_finish: Array[bool] = []
	actor.lifecycle_finished.connect(func(_id: String, final_state: String):
		finished.append(final_state)
		session_active_at_finish.append(actor.service_session_active)
	)

	# Test-only time scaling shortens the real wait while exercising the actual
	# route tween, service timer, departure tween, completion, and cleanup callbacks.
	var previous_time_scale := Engine.time_scale
	Engine.time_scale = 20.0
	actor.start_route(Vector3(4.0, 0.12, -8.2), Vector3(3.0, 0.12, -4.0), Vector3(0.0, 0.12, 0.0), Vector3(-3.0, 0.12, -4.0), Vector3(-4.0, 0.12, -8.2))
	await create_timer(0.7, true, false, true).timeout
	Engine.time_scale = previous_time_scale

	_check(finished.size() == 1 and finished[0] == VehicleActor.STATE_COMPLETED, "normal route tween and service timer reach completed state")
	_check(session_active_at_finish.size() == 1 and not session_active_at_finish[0], "normal completion invalidates service session")
	_check(finished.size() == 1, "normal completion emits lifecycle_finished exactly once")

func _test_failure_from_each_active_state() -> void:
	for active_state in [VehicleActor.STATE_ENTERING, VehicleActor.STATE_SERVICING, VehicleActor.STATE_LEAVING]:
		var actor = VehicleActor.new()
		root.add_child(actor)
		actor._transition(VehicleActor.STATE_ENTERING)
		if active_state != VehicleActor.STATE_ENTERING:
			actor._transition(VehicleActor.STATE_SERVICING)
		if active_state == VehicleActor.STATE_LEAVING:
			actor._transition(VehicleActor.STATE_LEAVING)
		var finished: Array[String] = []
		actor.lifecycle_finished.connect(func(_id: String, final_state: String): finished.append(final_state))
		actor.fail_lifecycle()
		actor.fail_lifecycle()
		_check(actor.state == VehicleActor.STATE_FAILED, "failure from %s reaches failed terminal state" % active_state)
		_check(not actor.service_session_active, "failure from %s invalidates session" % active_state)
		_check(finished.size() == 1 and finished[0] == VehicleActor.STATE_FAILED, "cleanup from %s is idempotent" % active_state)
	await process_frame

func _test_next_queued_vehicle_after_failure() -> void:
	var processor = Processor.new()
	root.add_child(processor)
	var received: Array[String] = []
	processor.event_ready.connect(func(event: Dictionary): received.append(String(event.event_id)))
	processor.submit(_event("evt_failure_current"))
	processor.submit(_event("evt_failure_next"))
	var actor = VehicleActor.new()
	root.add_child(actor)
	actor._transition(VehicleActor.STATE_ENTERING)
	actor.lifecycle_finished.connect(func(_id: String, _state: String): processor.finish_current())
	actor.fail_lifecycle()
	_check(received == ["evt_failure_current", "evt_failure_next"], "next FIFO vehicle dispatches after active lifecycle failure cleanup")
	processor.free()
	await process_frame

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
