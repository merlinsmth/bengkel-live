extends Node3D

signal lifecycle_finished(vehicle_instance_id: String, final_state: String)

const STATE_WAITING := "waiting"
const STATE_ENTERING := "entering"
const STATE_SERVICING := "servicing"
const STATE_LEAVING := "leaving"
const STATE_COMPLETED := "completed"
const STATE_FAILED := "failed"
const GarageLayout = preload("res://scripts/garage_layout.gd")
const SERVICE_ROUTE_INDEX := GarageLayout.SERVICE_ROUTE_INDEX
const LOCAL_FORWARD_AXIS := Vector3(0.0, 0.0, 1.0)

var vehicle_instance_id := ""
var state := STATE_WAITING
var service_session_active := true
var route_segment_index := 0
var _route_points: Array = []
var _cleanup_done := false
var _movement_tween: Tween

static func heading_for_segment(start: Vector3, finish: Vector3) -> float:
	var direction := finish - start
	direction.y = 0.0
	return atan2(direction.x, direction.z)

func configure(instance_id: String) -> void:
	vehicle_instance_id = instance_id
	_build_placeholder_vehicle()

func start_route(route_points: Array) -> void:
	if state != STATE_WAITING or route_points.size() < SERVICE_ROUTE_INDEX + 2:
		return
	_route_points = route_points.duplicate()
	global_position = _route_points[0]
	route_segment_index = 1
	# Set the initial nose direction before movement; never rotate in place at spawn.
	rotation.y = heading_for_segment(_route_points[0], _route_points[1])
	if not _transition(STATE_ENTERING):
		fail_lifecycle()
		return
	_move_to_next_route_point()

func _move_to_next_route_point() -> void:
	if route_segment_index >= _route_points.size():
		if state == STATE_LEAVING:
			_complete_lifecycle()
		return
	var target: Vector3 = _route_points[route_segment_index]
	var direction := target - global_position
	direction.y = 0.0
	if direction.length_squared() < 0.0001:
		_on_route_segment_completed()
		return
	var target_yaw := heading_for_segment(global_position, target)
	var duration := clampf(direction.length() / 5.0, 0.65, 3.0)
	_movement_tween = create_tween()
	if absf(wrapf(target_yaw - rotation.y, -PI, PI)) > 0.015:
		_movement_tween.tween_property(self, "rotation:y", target_yaw, 0.32).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	_movement_tween.tween_property(self, "global_position", target, duration).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	_movement_tween.tween_callback(_on_route_segment_completed)

func _on_route_segment_completed() -> void:
	if state != STATE_ENTERING and state != STATE_LEAVING:
		return
	if state == STATE_ENTERING and route_segment_index == SERVICE_ROUTE_INDEX:
		_begin_service()
		return
	route_segment_index += 1
	_move_to_next_route_point()

func _begin_service() -> void:
	if not _transition(STATE_SERVICING):
		fail_lifecycle()
		return
	var service_timer := get_tree().create_timer(3.0)
	service_timer.timeout.connect(_begin_departure)

func _begin_departure() -> void:
	if state != STATE_SERVICING:
		return
	if not _transition(STATE_LEAVING):
		fail_lifecycle()
		return
	route_segment_index += 1
	_move_to_next_route_point()

func fail_lifecycle() -> void:
	if state == STATE_COMPLETED or state == STATE_FAILED:
		_cleanup()
		return
	if state == STATE_WAITING:
		return
	_transition(STATE_FAILED)
	_invalidate_session()
	if _movement_tween and _movement_tween.is_running():
		_movement_tween.kill()
	_cleanup()

func _complete_lifecycle() -> void:
	if state != STATE_LEAVING:
		return
	if not _transition(STATE_COMPLETED):
		fail_lifecycle()
		return
	_invalidate_session()
	_cleanup()

func _transition(next_state: String) -> bool:
	var allowed := {
		STATE_WAITING: [STATE_ENTERING],
		STATE_ENTERING: [STATE_SERVICING, STATE_FAILED],
		STATE_SERVICING: [STATE_LEAVING, STATE_FAILED],
		STATE_LEAVING: [STATE_COMPLETED, STATE_FAILED]
	}
	if not allowed.has(state) or not allowed[state].has(next_state):
		return false
	state = next_state
	return true

func _invalidate_session() -> void:
	service_session_active = false

func _cleanup() -> void:
	if _cleanup_done:
		return
	_cleanup_done = true
	lifecycle_finished.emit(vehicle_instance_id, state)
	queue_free()

func _build_placeholder_vehicle() -> void:
	# Visual nose is local +Z; headlights/hood are front, tail lamps are rear.
	var body := MeshInstance3D.new()
	body.name = "PlaceholderCarBody"
	var body_mesh := BoxMesh.new()
	body_mesh.size = Vector3(1.75, 0.68, 3.25)
	body.mesh = body_mesh
	body.position = Vector3(0, 0.72, 0)
	body.material_override = _material(Color(0.16, 0.43, 0.66))
	add_child(body)

	var hood := MeshInstance3D.new()
	hood.name = "FrontHood"
	var hood_mesh := BoxMesh.new()
	hood_mesh.size = Vector3(1.48, 0.16, 0.82)
	hood.mesh = hood_mesh
	hood.position = Vector3(0, 1.08, 0.92)
	hood.material_override = _material(Color(0.20, 0.49, 0.72))
	add_child(hood)

	var front_bumper := MeshInstance3D.new()
	front_bumper.name = "FrontBumper"
	var bumper_mesh := BoxMesh.new()
	bumper_mesh.size = Vector3(1.72, 0.20, 0.16)
	front_bumper.mesh = bumper_mesh
	front_bumper.position = Vector3(0, 0.49, 1.68)
	front_bumper.material_override = _material(Color(0.12, 0.15, 0.17))
	add_child(front_bumper)

	for side in [-1.0, 1.0]:
		var headlight := MeshInstance3D.new()
		headlight.name = "FrontHeadlight"
		var light_mesh := BoxMesh.new()
		light_mesh.size = Vector3(0.28, 0.12, 0.08)
		headlight.mesh = light_mesh
		headlight.position = Vector3(side * 0.58, 0.78, 1.66)
		headlight.material_override = _material(Color(1.0, 0.88, 0.55))
		add_child(headlight)
		var taillight := MeshInstance3D.new()
		taillight.name = "RearTaillight"
		var tail_mesh := BoxMesh.new()
		tail_mesh.size = Vector3(0.28, 0.12, 0.08)
		taillight.mesh = tail_mesh
		taillight.position = Vector3(side * 0.58, 0.78, -1.66)
		taillight.material_override = _material(Color(0.82, 0.12, 0.10))
		add_child(taillight)

	var cabin := MeshInstance3D.new()
	cabin.name = "Cabin"
	var cabin_mesh := BoxMesh.new()
	cabin_mesh.size = Vector3(1.28, 0.58, 1.38)
	cabin.mesh = cabin_mesh
	cabin.position = Vector3(0, 1.28, -0.28)
	cabin.material_override = _material(Color(0.32, 0.55, 0.66, 0.82))
	add_child(cabin)

	for side in [-1.0, 1.0]:
		for axle in [-0.98, 0.98]:
			var wheel := MeshInstance3D.new()
			wheel.name = "Wheel"
			var wheel_mesh := CylinderMesh.new()
			wheel_mesh.top_radius = 0.31
			wheel_mesh.bottom_radius = 0.31
			wheel_mesh.height = 0.2
			wheel.mesh = wheel_mesh
			wheel.position = Vector3(side * 0.88, 0.43, axle)
			wheel.rotation.z = PI / 2.0
			wheel.material_override = _material(Color(0.045, 0.05, 0.06))
			add_child(wheel)

	var driver := MeshInstance3D.new()
	driver.name = "DriverPlaceholder"
	var driver_mesh := SphereMesh.new()
	driver_mesh.radius = 0.19
	driver_mesh.height = 0.38
	driver.mesh = driver_mesh
	driver.position = Vector3(-0.28, 1.28, -0.20)
	driver.material_override = _material(Color(0.88, 0.69, 0.48))
	add_child(driver)

func _material(color: Color) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = 0.82
	return material
