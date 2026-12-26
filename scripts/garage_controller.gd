extends Node3D

const EventProcessorScript = preload("res://scripts/core/event_processor.gd")
const VehicleActorScript = preload("res://scripts/vehicles/vehicle_actor.gd")
const Layout = preload("res://scripts/garage_layout.gd")

const GARAGE_WIDTH = Layout.GARAGE_WIDTH
const GARAGE_DEPTH = Layout.GARAGE_DEPTH
const GARAGE_HALF_WIDTH = Layout.GARAGE_HALF_WIDTH
const GARAGE_HALF_DEPTH = Layout.GARAGE_HALF_DEPTH
const ROOF_UNDERSIDE_Y = Layout.ROOF_UNDERSIDE_Y
const ROOF_TOP_Y = Layout.ROOF_TOP_Y
const CAMERA_POSITION = Layout.CAMERA_POSITION
const CAMERA_TARGET = Layout.CAMERA_TARGET
const SOLID_STRUCTURE_COUNT = Layout.SOLID_STRUCTURE_COUNT
const VEHICLE_ROUTE = Layout.VEHICLE_ROUTE

@export var show_route_debug := false

var _event_processor
var _active_vehicle
var _arrival_counter := 0
var _last_event: Dictionary = {}
var _garage_camera: Camera3D
var _camera_focus: Vector3
var _status_label: Label
var _queue_label: Label
var _arrival_button: Button

func _process(delta: float) -> void:
	if not is_instance_valid(_garage_camera):
		return
	var desired_focus := CAMERA_TARGET
	if is_instance_valid(_active_vehicle):
		# Fixed interior camera position with a gentle pan; bias keeps the service bay in context.
		desired_focus = _active_vehicle.global_position.lerp(Layout.SERVICE_POINT, 0.05) + Vector3.UP * 1.1
	_camera_focus = _camera_focus.lerp(desired_focus, 1.0 - exp(-delta * 7.0))
	_garage_camera.look_at(_camera_focus, Vector3.UP)

func _ready() -> void:
	_camera_focus = CAMERA_TARGET
	_build_environment()
	_build_camera_and_lighting()
	_build_operator_ui()
	_event_processor = EventProcessorScript.new()
	_event_processor.name = "LocalEventProcessor"
	add_child(_event_processor)
	_event_processor.event_ready.connect(_on_event_ready)
	_event_processor.event_result.connect(_on_event_result)
	if show_route_debug:
		_build_route_debug()
	_set_status("Ready. Submit a local vehicle_arrival event.")
	_update_queue_label()

func _build_environment() -> void:
	_add_box(self, "Ground", Vector3(0, -0.30, -1.0), Vector3(52, 0.4, 52), Color(0.29, 0.34, 0.32))
	_add_box(self, "GarageFloor", Vector3(0, -0.06, 0), Vector3(GARAGE_WIDTH, 0.18, GARAGE_DEPTH), Color(0.43, 0.45, 0.43), true)

	# Rear and left-side circulation only. No public road across the camera-facing front.
	_add_box(self, "RearPublicRoad", Vector3(0, -0.08, -22.0), Vector3(43, 0.12, 4.0), Color(0.10, 0.12, 0.14))
	_add_box(self, "LeftSidePublicRoad", Vector3(-22.0, -0.08, 0), Vector3(4.0, 0.12, 39.0), Color(0.10, 0.12, 0.14))
	_add_box(self, "RearRoadEdge", Vector3(0, 0.0, -24.1), Vector3(43, 0.08, 0.12), Color(0.78, 0.72, 0.55))
	_add_box(self, "SideRoadEdge", Vector3(-24.1, 0.0, 0), Vector3(0.12, 39.0, 0.08), Color(0.78, 0.72, 0.55))

	# High, broad canopy; the camera is inside its footprint and below its underside.
	_add_box(self, "CanopyRoof", Vector3(0, ROOF_TOP_Y, 0), Vector3(GARAGE_WIDTH, 0.5, GARAGE_DEPTH), Color(0.18, 0.25, 0.28), true)

	# Open-sided canopy: gate posts identify the rear/right entrance and separate left exit.
	# No tall perimeter walls are placed in the camera's line of sight.
	for support_position in [
		Vector3(6.0, 5.5, -14.0),
		Vector3(13.0, 5.5, -14.0),
		Vector3(-17.0, 5.5, 8.0),
		Vector3(-17.0, 5.5, 16.0),
		Vector3(17.0, 5.5, 13.0),
		Vector3(-17.0, 5.5, -13.0)
	]:
		_add_box(self, "CanopySupportPost", support_position, Vector3(0.42, 11.0, 0.42), Color(0.23, 0.29, 0.31), true)
	_add_box(self, "RearCanopyBeam", Vector3(0, 11.0, -14.0), Vector3(35.0, 0.45, 0.45), Color(0.23, 0.29, 0.31), true)
	_add_box(self, "LeftCanopyBeam", Vector3(-17.0, 11.0, 0), Vector3(0.45, 0.45, 29.0), Color(0.23, 0.29, 0.31), true)
	_add_box(self, "RightCanopyBeam", Vector3(17.0, 11.0, 0), Vector3(0.45, 0.45, 29.0), Color(0.23, 0.29, 0.31), true)
	_add_box(self, "FrontCanopyBeam", Vector3(0, 11.0, 14.0), Vector3(35.0, 0.45, 0.45), Color(0.23, 0.29, 0.31), true)

	# Diagonal service bay aligned to the straight circulation axis (local +Z faces southwest).
	_add_box(self, "ServiceBay", Vector3(0, 0.045, -6.0), Vector3(25.0, 0.035, 11.0), Color(0.31, 0.35, 0.36), false, PI / 4.0)
	for offset in [-5.2, 5.2]:
		var line_position := Vector3(offset * sin(PI / 4.0), 0.08, -6.0 + offset * cos(PI / 4.0))
		_add_box(self, "BayLongLine", line_position, Vector3(25.0, 0.025, 0.08), Color(0.94, 0.68, 0.24), false, PI / 4.0)
	_add_box(self, "ServiceWorkZoneFront", Vector3(-3.0, 0.075, -2.0), Vector3(5.0, 0.025, 2.2), Color(0.22, 0.31, 0.32))
	_add_box(self, "ServiceWorkZoneRear", Vector3(3.0, 0.075, -10.0), Vector3(5.0, 0.025, 2.2), Color(0.22, 0.31, 0.32))
	_add_box(self, "ServiceWorkZoneThird", Vector3(-3.0, 0.075, -10.0), Vector3(4.0, 0.025, 2.0), Color(0.22, 0.31, 0.32))

	# Low-poly workshop equipment defines useful perimeter zones without narrowing the vehicle lane.
	_add_box(self, "ToolCabinetRearLeft", Vector3(-14.0, 0.9, -11.0), Vector3(2.2, 1.8, 1.0), Color(0.68, 0.24, 0.16))
	_add_box(self, "WorkbenchFrontLeft", Vector3(-13.0, 0.65, 11.0), Vector3(3.4, 1.3, 1.4), Color(0.30, 0.34, 0.37))
	_add_box(self, "PartsCabinetFrontRight", Vector3(14.0, 0.9, 9.0), Vector3(2.2, 1.8, 1.0), Color(0.18, 0.34, 0.48))
	_add_box(self, "OverheadLightFront", Vector3(0.0, 10.85, 8.0), Vector3(8.0, 0.18, 0.55), Color(1.0, 0.82, 0.48))
	_add_box(self, "OverheadLightRear", Vector3(0.0, 10.85, -8.0), Vector3(8.0, 0.18, 0.55), Color(1.0, 0.82, 0.48))

	# Clear visual markers for the two distinct openings.
	_add_box(self, "EntryThreshold", Vector3(9.0, 0.055, -14.2), Vector3(8.0, 0.025, 0.12), Color(0.32, 0.75, 0.58))
	_add_box(self, "ExitThreshold", Vector3(-17.2, 0.055, 12.0), Vector3(0.12, 8.0, 0.025), Color(0.95, 0.66, 0.28))

	# Reserved host/comment zones remain outside the diagonal service corridor.
	_add_box(self, "HostPlaceholderPlatform", Vector3(9.0, 0.28, 6.0), Vector3(3.0, 0.55, 2.5), Color(0.31, 0.35, 0.39))
	_add_box(self, "CommentAreaPlaceholder", Vector3(-8.0, 0.18, 8.0), Vector3(3.0, 0.28, 2.5), Color(0.25, 0.30, 0.34))

func _build_camera_and_lighting() -> void:
	_garage_camera = Camera3D.new()
	_garage_camera.name = "InteriorThreeQuarterCamera"
	_garage_camera.position = CAMERA_POSITION
	_garage_camera.fov = Layout.CAMERA_FOV
	_garage_camera.current = true
	add_child(_garage_camera)
	_garage_camera.look_at(CAMERA_TARGET, Vector3.UP)

	var sun := DirectionalLight3D.new()
	sun.name = "WarmLateAfternoonLight"
	sun.rotation_degrees = Vector3(-42, -32, 0)
	sun.light_energy = 1.15
	sun.light_color = Color(1.0, 0.78, 0.57)
	add_child(sun)

	var canopy_light := OmniLight3D.new()
	canopy_light.name = "GaragePracticalLight"
	canopy_light.position = Vector3(0, 7.7, -4.0)
	canopy_light.light_color = Color(1.0, 0.78, 0.52)
	canopy_light.light_energy = 1.5
	canopy_light.omni_range = 22.0
	add_child(canopy_light)

	var environment := WorldEnvironment.new()
	var world := Environment.new()
	world.background_mode = Environment.BG_COLOR
	world.background_color = Color(0.34, 0.42, 0.53)
	world.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	world.ambient_light_color = Color(0.55, 0.57, 0.62)
	world.ambient_light_energy = 0.7
	environment.environment = world
	add_child(environment)

func _build_route_debug() -> void:
	# Explicitly opt-in debug-only path visualization; absent from normal presentation.
	for index in range(Layout.VEHICLE_ROUTE.size()):
		var marker := MeshInstance3D.new()
		marker.name = "RouteDebugWaypoint_%02d" % index
		var sphere := SphereMesh.new()
		sphere.radius = 0.22
		sphere.height = 0.44
		marker.mesh = sphere
		marker.position = Layout.VEHICLE_ROUTE[index] + Vector3.UP * 0.25
		marker.material_override = _debug_material(Color(0.15, 0.95, 0.55))
		add_child(marker)
		if index > 0:
			var start: Vector3 = Layout.VEHICLE_ROUTE[index - 1] + Vector3.UP * 0.18
			var finish: Vector3 = Layout.VEHICLE_ROUTE[index] + Vector3.UP * 0.18
			var delta := finish - start
			var line := MeshInstance3D.new()
			line.name = "RouteDebugSegment_%02d" % index
			var cylinder := CylinderMesh.new()
			cylinder.top_radius = 0.07
			cylinder.bottom_radius = 0.07
			cylinder.height = delta.length()
			line.mesh = cylinder
			line.position = (start + finish) * 0.5
			line.look_at(finish, Vector3.UP)
			line.rotate_object_local(Vector3.RIGHT, PI / 2.0)
			line.material_override = _debug_material(Color(1.0, 0.82, 0.12))
			add_child(line)

func _debug_material(color: Color) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	emission_enabled(material, color)
	return material

func emission_enabled(material: StandardMaterial3D, color: Color) -> void:
	material.emission_enabled = true
	material.emission = color

func _build_operator_ui() -> void:
	var canvas := CanvasLayer.new()
	canvas.name = "LocalSimulatorUI"
	add_child(canvas)
	var panel := PanelContainer.new()
	panel.position = Vector2(18, 18)
	panel.custom_minimum_size = Vector2(300, 0)
	canvas.add_child(panel)
	var layout := VBoxContainer.new()
	layout.add_theme_constant_override("separation", 8)
	panel.add_child(layout)
	var heading := Label.new()
	heading.text = "BENGKEL LIVE  |  LOCAL SIMULATOR"
	heading.add_theme_font_size_override("font_size", 17)
	layout.add_child(heading)
	_status_label = Label.new()
	_status_label.text = "Initializing..."
	_status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_status_label.custom_minimum_size = Vector2(270, 42)
	layout.add_child(_status_label)
	_queue_label = Label.new()
	layout.add_child(_queue_label)
	_arrival_button = Button.new()
	_arrival_button.text = "Simulate vehicle arrival"
	_arrival_button.pressed.connect(_on_arrival_pressed)
	layout.add_child(_arrival_button)
	var duplicate_button := Button.new()
	duplicate_button.text = "Resubmit last event (duplicate test)"
	duplicate_button.pressed.connect(_on_duplicate_pressed)
	layout.add_child(duplicate_button)
	var invalid_button := Button.new()
	invalid_button.text = "Submit invalid event (validation test)"
	invalid_button.pressed.connect(_on_invalid_pressed)
	layout.add_child(invalid_button)
	var hint := Label.new()
	hint.text = "Rear/right entry → straight service lane → separate left-side exit."
	hint.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	layout.add_child(hint)

func _on_arrival_pressed() -> void:
	_arrival_counter += 1
	var event_id := "sim_arrival_%04d" % _arrival_counter
	_last_event = _make_arrival_event(event_id)
	_event_processor.submit(_last_event)
	_update_queue_label()

func _on_duplicate_pressed() -> void:
	if _last_event.is_empty():
		_set_status("No previous valid event to duplicate yet.")
		return
	_event_processor.submit(_last_event.duplicate(true))
	_update_queue_label()

func _on_invalid_pressed() -> void:
	var invalid_event := _make_arrival_event("sim_invalid_%04d" % (_arrival_counter + 1))
	invalid_event.erase("payload")
	_event_processor.submit(invalid_event)
	_update_queue_label()

func _make_arrival_event(event_id: String) -> Dictionary:
	return {
		"schema_version": "1.0",
		"event_id": event_id,
		"event_type": "vehicle_arrival",
		"timestamp": int(Time.get_unix_time_from_system() * 1000.0),
		"source": "simulation",
		"payload": {
			"vehicle_id": "placeholder_sedan",
			"viewer_id": "local_viewer",
			"display_name_raw": "Local Viewer",
			"display_name_safe": "Local Viewer"
		}
	}

func _on_event_ready(event: Dictionary) -> void:
	if is_instance_valid(_active_vehicle):
		_active_vehicle.fail_lifecycle()
		_set_status("Lifecycle guard triggered; previous vehicle was failed safely.")
		return
	var vehicle = VehicleActorScript.new()
	vehicle.name = "Vehicle_%s" % String(event["event_id"])
	vehicle.configure("vehicle_instance_%04d" % _arrival_counter)
	add_child(vehicle)
	_active_vehicle = vehicle
	vehicle.lifecycle_finished.connect(_on_vehicle_finished)
	vehicle.start_route(VEHICLE_ROUTE.duplicate())
	_set_status("Accepted %s — straight diagonal route, separate forward exit." % String(event["event_id"]))
	_update_queue_label()

func _on_vehicle_finished(instance_id: String, final_state: String) -> void:
	_active_vehicle = null
	_set_status("%s finished with state: %s. Service flow released." % [instance_id, final_state])
	_event_processor.finish_current()
	_update_queue_label()

func _on_event_result(event_id: String, accepted: bool, reason: String) -> void:
	if not accepted:
		_set_status("Rejected %s: %s" % [event_id if not event_id.is_empty() else "event", reason])
	elif not reason.is_empty():
		_set_status("Accepted %s." % event_id)

func _update_queue_label() -> void:
	if is_instance_valid(_queue_label) and is_instance_valid(_event_processor):
		_queue_label.text = "Waiting normal events: %d" % _event_processor.pending_count()

func _set_status(message: String) -> void:
	if is_instance_valid(_status_label):
		_status_label.text = message

func _add_box(parent: Node3D, node_name: String, position: Vector3, size: Vector3, color: Color, solid: bool = false, yaw: float = 0.0) -> MeshInstance3D:
	var mesh_instance := MeshInstance3D.new()
	mesh_instance.name = node_name
	var box := BoxMesh.new()
	box.size = size
	mesh_instance.mesh = box
	mesh_instance.position = position
	mesh_instance.rotation.y = yaw
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = 0.88
	mesh_instance.material_override = material
	parent.add_child(mesh_instance)
	if solid:
		var static_body := StaticBody3D.new()
		static_body.name = "%sCollision" % node_name
		static_body.position = position
		static_body.rotation.y = yaw
		var collision := CollisionShape3D.new()
		var collision_box := BoxShape3D.new()
		collision_box.size = size
		collision.shape = collision_box
		static_body.add_child(collision)
		parent.add_child(static_body)
	return mesh_instance
