extends SceneTree

const Validator = preload("res://scripts/core/event_validator.gd")
const Processor = preload("res://scripts/core/event_processor.gd")
const VehicleActor = preload("res://scripts/vehicles/vehicle_actor.gd")
const GarageLayout = preload("res://scripts/garage_layout.gd")

var _failures := 0

func _initialize() -> void:
	call_deferred("_run_tests")

func _run_tests() -> void:
	_test_valid_envelope()
	_test_invalid_envelope_does_not_reserve_id()
	_test_duplicate_submission()
	_test_disallowed_source()
	_test_fifo_processor()
	_test_garage_camera_and_collision_layout()
	_test_straight_route_heading_and_clearance()
	await _test_normal_vehicle_completion()
	await _test_failure_from_each_active_state()
	await _test_next_queued_vehicle_after_failure()
	if _failures == 0:
		print("PASS: all BENGKEL LIVE core, lifecycle, spatial layout and route tests")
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

func _test_garage_camera_and_collision_layout() -> void:
	var camera_position: Vector3 = GarageLayout.CAMERA_POSITION
	_check(camera_position.x > 0.0 and camera_position.x < GarageLayout.GARAGE_HALF_WIDTH, "camera is inside garage width")
	_check(camera_position.z > 0.0 and camera_position.z < GarageLayout.GARAGE_HALF_DEPTH, "camera is inside garage depth")
	_check(camera_position.y < GarageLayout.ROOF_UNDERSIDE_Y and camera_position.y > 4.0, "camera is elevated and physically beneath canopy")
	_check(GarageLayout.GARAGE_WIDTH >= 34.0 and GarageLayout.GARAGE_DEPTH >= 28.0, "workshop footprint provides expanded interior clearance")
	_check(GarageLayout.CAMERA_FOV <= 55.0, "portrait framing does not rely on an extreme wide FOV")
	_check(GarageLayout.SOLID_STRUCTURE_COUNT == 14, "expected structural collision count is explicit")

func _test_straight_route_heading_and_clearance() -> void:
	var points: Array[Vector3] = GarageLayout.VEHICLE_ROUTE
	_check(points.size() == 5, "route is reduced to five essential points")
	_check(points[0].x > GarageLayout.GARAGE_HALF_WIDTH * 0.5 and points[0].z < -GarageLayout.GARAGE_HALF_DEPTH, "vehicle approaches from rear/right circulation")
	_check(points[1].z > GarageLayout.REAR_WALL_Z and points[1].x > GarageLayout.REAR_ENTRY_X_MIN and points[1].x < GarageLayout.REAR_ENTRY_X_MAX, "entry waypoint is inside the designated rear/right opening")
	_check(points[2].distance_to(GarageLayout.SERVICE_POINT) < 0.001, "vehicle stops at the service bay center")
	_check(points[3].x > GarageLayout.LEFT_WALL_X and points[3].x < GarageLayout.GARAGE_HALF_WIDTH and points[3].z > GarageLayout.LEFT_EXIT_Z_MIN and points[3].z < GarageLayout.LEFT_EXIT_Z_MAX, "exit waypoint is inside the separate left-side opening")
	_check(points[4].x < -GarageLayout.GARAGE_HALF_WIDTH and points[4].z > GarageLayout.GARAGE_HALF_DEPTH, "vehicle leaves through left-side circulation")
	var reference_heading := VehicleActor.heading_for_segment(points[0], points[1])
	for index in range(1, points.size()):
		var direction := (points[index] - points[index - 1]).normalized()
		var heading := VehicleActor.heading_for_segment(points[index - 1], points[index])
		var forward := Vector3(sin(heading), 0.0, cos(heading))
		_check(direction.dot(forward) > 0.999, "vehicle +Z front faces travel direction on segment %d" % index)
		_check(absf(wrapf(heading - reference_heading, -PI, PI)) < 0.002, "route has no unnecessary heading change at segment %d" % index)
	_check(_crossing_x_at_z(points[0], points[1], GarageLayout.REAR_WALL_Z) > GarageLayout.REAR_ENTRY_X_MIN, "entry crosses rear wall only within its opening")
	var entry_crossing := _crossing_x_at_z(points[0], points[1], GarageLayout.REAR_WALL_Z)
	var projected_half_extent := (3.25 + 1.75) * 0.5 * sin(PI / 4.0)
	_check(entry_crossing - GarageLayout.REAR_ENTRY_X_MIN > projected_half_extent and GarageLayout.REAR_ENTRY_X_MAX - entry_crossing > projected_half_extent, "vehicle body clears both sides of rear entry opening")
	_check(_crossing_z_at_x(points[3], points[4], GarageLayout.LEFT_WALL_X) > GarageLayout.LEFT_EXIT_Z_MIN, "exit crosses left wall only within its opening")
	var exit_crossing := _crossing_z_at_x(points[3], points[4], GarageLayout.LEFT_WALL_X)
	_check(exit_crossing - GarageLayout.LEFT_EXIT_Z_MIN > projected_half_extent and GarageLayout.LEFT_EXIT_Z_MAX - exit_crossing > projected_half_extent, "vehicle body clears both sides of left exit opening")
	_check(absf(points[0].x + points[0].z + 6.0) < 0.001 and absf(points[4].x + points[4].z + 6.0) < 0.001, "route is one continuous straight circulation axis")

func _crossing_x_at_z(start: Vector3, finish: Vector3, z_plane: float) -> float:
	var amount := (z_plane - start.z) / (finish.z - start.z)
	return lerpf(start.x, finish.x, amount)

func _crossing_z_at_x(start: Vector3, finish: Vector3, x_plane: float) -> float:
	var amount := (x_plane - start.x) / (finish.x - start.x)
	return lerpf(start.z, finish.z, amount)

func _test_normal_vehicle_completion() -> void:
	var actor = VehicleActor.new()
	root.add_child(actor)
	var finished: Array[String] = []
	var session_active_at_finish: Array[bool] = []
	actor.lifecycle_finished.connect(func(_id: String, final_state: String):
		finished.append(final_state)
		session_active_at_finish.append(actor.service_session_active)
	)
	var previous_time_scale := Engine.time_scale
	Engine.time_scale = 20.0
	actor.start_route(GarageLayout.VEHICLE_ROUTE.duplicate())
	await create_timer(1.2, true, false, true).timeout
	Engine.time_scale = previous_time_scale
	_check(finished.size() == 1 and finished[0] == VehicleActor.STATE_COMPLETED, "straight route and service timer reach completed state")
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
