class_name VehicleActor
extends Node3D

signal lifecycle_finished(vehicle_instance_id: String, final_state: String)

const STATE_WAITING := "waiting"
const STATE_ENTERING := "entering"
const STATE_SERVICING := "servicing"
const STATE_LEAVING := "leaving"
const STATE_COMPLETED := "completed"
const STATE_FAILED := "failed"

var vehicle_instance_id := ""
var state := STATE_WAITING
var service_session_active := true
var _cleanup_done := false
var _movement_tween: Tween

func configure(instance_id: String) -> void:
	vehicle_instance_id = instance_id
	_build_placeholder_vehicle()

func start_route(entry_point: Vector3, entry_bend_point: Vector3, service_point: Vector3, exit_bend_point: Vector3, exit_point: Vector3) -> void:
	if state != STATE_WAITING: return
	global_position = entry_point
	if not _transition(STATE_ENTERING):
		fail_lifecycle()
		return
	_face_toward(entry_bend_point)
	_movement_tween = create_tween()
	_movement_tween.tween_property(self, "global_position", entry_bend_point, 1.0).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	_movement_tween.tween_callback(_move_to_service.bind(service_point, exit_bend_point, exit_point))

func _move_to_service(service_point: Vector3, exit_bend_point: Vector3, exit_point: Vector3) -> void:
	if state != STATE_ENTERING: return
	_face_toward(service_point)
	_movement_tween = create_tween()
	_movement_tween.tween_property(self, "global_position", service_point, 1.25).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	_movement_tween.tween_callback(_begin_service.bind(exit_bend_point, exit_point))

func fail_lifecycle() -> void:
	if state == STATE_COMPLETED or state == STATE_FAILED:
		_cleanup()
		return
	if state == STATE_WAITING:
		# Waiting-state withdrawal is explicitly unresolved in P1-06.
		return
	_transition(STATE_FAILED)
	_invalidate_session()
	if _movement_tween and _movement_tween.is_running():
		_movement_tween.kill()
	_cleanup()

func _begin_service(exit_bend_point: Vector3, exit_point: Vector3) -> void:
	if state != STATE_ENTERING:
		return
	if not _transition(STATE_SERVICING):
		fail_lifecycle()
		return
	# Placeholder visual service beat; this is not an AI/TTS timeout.
	var service_timer := get_tree().create_timer(3.0)
	service_timer.timeout.connect(_begin_departure.bind(exit_bend_point, exit_point))

func _begin_departure(exit_bend_point: Vector3, exit_point: Vector3) -> void:
	if state != STATE_SERVICING: return
	if not _transition(STATE_LEAVING):
		fail_lifecycle()
		return
	_face_toward(exit_bend_point)
	_movement_tween = create_tween()
	_movement_tween.tween_property(self, "global_position", exit_bend_point, 1.0).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	_movement_tween.tween_callback(_move_to_exit.bind(exit_point))

func _move_to_exit(exit_point: Vector3) -> void:
	if state != STATE_LEAVING: return
	_face_toward(exit_point)
	_movement_tween = create_tween()
	_movement_tween.tween_property(self, "global_position", exit_point, 1.25).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	_movement_tween.tween_callback(_complete_lifecycle)

func _face_toward(target: Vector3) -> void:
	var direction := target - global_position
	direction.y = 0.0
	if direction.length_squared() < 0.0001: return
	var target_yaw := atan2(-direction.x, -direction.z)
	var rotation_tween := create_tween()
	rotation_tween.tween_property(self, "rotation:y", target_yaw, 0.45).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)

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
	var body := MeshInstance3D.new()
	body.name = "PlaceholderCarBody"
	var body_mesh := BoxMesh.new()
	body_mesh.size = Vector3(1.55, 0.62, 2.8)
	body.mesh = body_mesh
	body.position = Vector3(0, 0.72, 0)
	body.material_override = _material(Color(0.16, 0.43, 0.66))
	add_child(body)

	var cabin := MeshInstance3D.new()
	cabin.name = "Cabin"
	var cabin_mesh := BoxMesh.new()
	cabin_mesh.size = Vector3(1.18, 0.58, 1.35)
	cabin.mesh = cabin_mesh
	cabin.position = Vector3(0, 1.27, -0.12)
	cabin.material_override = _material(Color(0.32, 0.55, 0.66, 0.82))
	add_child(cabin)

	for side in [-1.0, 1.0]:
		for axle in [-0.88, 0.88]:
			var wheel := MeshInstance3D.new()
			wheel.name = "Wheel"
			var wheel_mesh := CylinderMesh.new()
			wheel_mesh.top_radius = 0.31
			wheel_mesh.bottom_radius = 0.31
			wheel_mesh.height = 0.2
			wheel.mesh = wheel_mesh
			wheel.position = Vector3(side * 0.79, 0.43, axle)
			wheel.rotation.z = PI / 2.0
			wheel.material_override = _material(Color(0.045, 0.05, 0.06))
			add_child(wheel)

	var driver := MeshInstance3D.new()
	driver.name = "DriverPlaceholder"
	var driver_mesh := SphereMesh.new()
	driver_mesh.radius = 0.19
	driver_mesh.height = 0.38
	driver.mesh = driver_mesh
	driver.position = Vector3(-0.28, 1.28, -0.16)
	driver.material_override = _material(Color(0.88, 0.69, 0.48))
	add_child(driver)

func _material(color: Color) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = 0.82
	return material
