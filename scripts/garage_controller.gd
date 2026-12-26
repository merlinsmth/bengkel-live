extends Node3D

const EventProcessorScript = preload("res://scripts/core/event_processor.gd")
const VehicleActorScript = preload("res://scripts/vehicles/vehicle_actor.gd")

# The workshop is one coordinated footprint; the camera sits beneath this roof.
const GARAGE_WIDTH := 26.0
const GARAGE_DEPTH := 22.0
const GARAGE_HALF_WIDTH := GARAGE_WIDTH * 0.5
const GARAGE_HALF_DEPTH := GARAGE_DEPTH * 0.5
const ROOF_UNDERSIDE_Y := 7.05
const ROOF_TOP_Y := 7.3
const CAMERA_POSITION := Vector3(8.5, 5.7, 7.8)
const CAMERA_TARGET := Vector3(0.0, 1.35, -1.0)
const SOLID_STRUCTURE_COUNT := 13

# Route order is continuous and forward-facing: rear/right road -> bay -> left-side road.
const ENTRY_POINT := Vector3(16.0, 0.12, -14.0)
const ENTRY_APPROACH_POINT := Vector3(12.0, 0.12, -7.5)
const ENTRY_BEND_POINT := Vector3(7.0, 0.12, -3.5)
const SERVICE_POINT := Vector3(0.0, 0.12, 0.0)
const EXIT_BEND_POINT := Vector3(-6.0, 0.12, 3.5)
const EXIT_APPROACH_POINT := Vector3(-12.0, 0.12, 7.5)
const EXIT_POINT := Vector3(-16.0, 0.12, 11.5)
const VEHICLE_ROUTE: Array[Vector3] = [
	ENTRY_POINT,
	ENTRY_APPROACH_POINT,
	ENTRY_BEND_POINT,
	SERVICE_POINT,
	EXIT_BEND_POINT,
	EXIT_APPROACH_POINT,
	EXIT_POINT
]

var _event_processor
var _active_vehicle
var _arrival_counter := 0
var _last_event: Dictionary = {}
var _status_label: Label
var _queue_label: Label
var _arrival_button: Button

func _ready() -> void:
	_build_environment()
	_build_camera_and_lighting()
	_build_operator_ui()
	_event_processor = EventProcessorScript.new()
	_event_processor.name = "LocalEventProcessor"
	add_child(_event_processor)
	_event_processor.event_ready.connect(_on_event_ready)
	_event_processor.event_result.connect(_on_event_result)
	_set_status("Ready. Submit a local vehicle_arrival event.")
	_update_queue_label()

func _build_environment() -> void:
	_add_box(self, "Ground", Vector3(0, -0.30, -1.0), Vector3(42, 0.4, 42), Color(0.29, 0.34, 0.32))
	_add_box(self, "GarageFloor", Vector3(0, -0.06, 0), Vector3(GARAGE_WIDTH, 0.18, GARAGE_DEPTH), Color(0.43, 0.45, 0.43), true)
	_add_box(self, "GarageApron", Vector3(0, -0.035, 0), Vector3(24.8, 0.10, 20.8), Color(0.47, 0.48, 0.44))

	# Public circulation is behind and along the left side only; no road in front.
	_add_box(self, "RearPublicRoad", Vector3(0, -0.08, -15.5), Vector3(39, 0.12, 4.2), Color(0.10, 0.12, 0.14))
	_add_box(self, "LeftSidePublicRoad", Vector3(-16.5, -0.08, -1.0), Vector3(4.2, 0.12, 29.0), Color(0.10, 0.12, 0.14))
	_add_box(self, "RearRoadEdge", Vector3(0, 0.0, -17.7), Vector3(39, 0.08, 0.12), Color(0.78, 0.72, 0.55))
	_add_box(self, "SideRoadEdgeOuter", Vector3(-18.7, 0.0, -1.0), Vector3(0.12, 29.0, 0.08), Color(0.78, 0.72, 0.55))
	for x in [-15.0, -10.0, -5.0, 0.0, 5.0, 10.0, 15.0]:
		_add_box(self, "RearRoadDash", Vector3(x, 0.01, -15.5), Vector3(2.0, 0.025, 0.09), Color(0.88, 0.84, 0.69))

	# Large semi-outdoor canopy. Open camera-facing side keeps the service activity readable.
	_add_box(self, "CanopyRoof", Vector3(0, ROOF_TOP_Y, 0), Vector3(GARAGE_WIDTH, 0.5, GARAGE_DEPTH), Color(0.18, 0.25, 0.28))
	_add_box(self, "RearWallLeft", Vector3(-7.0, 2.0, -10.85), Vector3(12.0, 4.0, 0.3), Color(0.67, 0.62, 0.53), true)
	_add_box(self, "RearWallCenter", Vector3(3.0, 2.0, -10.85), Vector3(7.0, 4.0, 0.3), Color(0.67, 0.62, 0.53), true)
	# Rear/right corner remains open for the vehicle entrance.
	_add_box(self, "RightWallRear", Vector3(12.85, 2.0, -10.0), Vector3(0.3, 2.0, 4.0), Color(0.58, 0.60, 0.56), true)
	_add_box(self, "RightWallFront", Vector3(12.85, 2.0, 3.0), Vector3(0.3, 4.0, 16.0), Color(0.58, 0.60, 0.56), true)
	# Left-side opening at the forward end is the distinct exit.
	_add_box(self, "LeftWallRear", Vector3(-12.85, 2.0, -3.0), Vector3(0.3, 4.0, 16.0), Color(0.58, 0.60, 0.56), true)
	_add_box(self, "LeftWallFront", Vector3(-12.85, 2.0, 10.0), Vector3(0.3, 2.0, 2.0), Color(0.58, 0.60, 0.56), true)

	# Four perimeter supports are kept outside the vehicle corridor.
	for support_position in [
		Vector3(-12.0, 3.5, -10.0),
		Vector3(12.0, 3.5, 10.0),
		Vector3(-12.0, 3.5, 10.0)
	]:
		_add_box(self, "PerimeterCanopyPost", support_position, Vector3(0.38, 7.0, 0.38), Color(0.23, 0.29, 0.31), true)
	_add_box(self, "RearCanopyBeam", Vector3(0, 6.8, -10.0), Vector3(24.0, 0.42, 0.42), Color(0.23, 0.29, 0.31), true)
	_add_box(self, "LeftCanopyBeam", Vector3(-12.0, 6.8, 0), Vector3(0.42, 0.42, 20.0), Color(0.23, 0.29, 0.31), true)
	_add_box(self, "RightCanopyBeam", Vector3(12.0, 6.8, 0), Vector3(0.42, 0.42, 20.0), Color(0.23, 0.29, 0.31), true)

	# Large, open service bay with clear space around the vehicle.
	_add_box(self, "ServiceBay", Vector3(0, 0.045, 0), Vector3(8.4, 0.035, 11.0), Color(0.31, 0.35, 0.36))
	for x in [-4.1, 4.1]:
		_add_box(self, "BayLine", Vector3(x, 0.08, 0), Vector3(0.09, 0.025, 10.8), Color(0.94, 0.68, 0.24))
	for z in [-5.35, 5.35]:
		_add_box(self, "BayEndLine", Vector3(0, 0.08, z), Vector3(8.2, 0.025, 0.09), Color(0.94, 0.68, 0.24))
	_add_box(self, "ServicePitMarker", Vector3(0, 0.085, -3.6), Vector3(5.8, 0.025, 0.08), Color(0.93, 0.85, 0.65))

	# Lane markings clarify the distinct right/rear entrance and left/side exit.
	_add_box(self, "EntryLane", Vector3(13.8, -0.005, -11.2), Vector3(3.4, 0.08, 7.0), Color(0.20, 0.23, 0.24))
	_add_box(self, "ExitLane", Vector3(-14.2, -0.005, 10.8), Vector3(3.4, 0.08, 7.0), Color(0.20, 0.23, 0.24))
	_add_box(self, "EntryArrow", Vector3(12.0, 0.055, -8.7), Vector3(0.14, 0.025, 1.3), Color(0.32, 0.75, 0.58))
	_add_box(self, "ExitArrow", Vector3(-12.0, 0.055, 8.8), Vector3(0.14, 0.025, 1.3), Color(0.95, 0.66, 0.28))

	# Reserved host/comment staging remains modest and outside the service-bay footprint.
	_add_box(self, "HostPlaceholderPlatform", Vector3(8.2, 0.28, 4.0), Vector3(2.5, 0.55, 2.0), Color(0.31, 0.35, 0.39))
	_add_box(self, "CommentAreaPlaceholder", Vector3(-8.2, 0.18, 4.2), Vector3(2.5, 0.28, 2.0), Color(0.25, 0.30, 0.34))

func _build_camera_and_lighting() -> void:
	var camera := Camera3D.new()
	camera.name = "InteriorThreeQuarterCamera"
	camera.position = CAMERA_POSITION
	camera.fov = 54.0
	camera.current = true
	add_child(camera)
	camera.look_at(CAMERA_TARGET, Vector3.UP)

	var sun := DirectionalLight3D.new()
	sun.name = "WarmLateAfternoonLight"
	sun.rotation_degrees = Vector3(-48, -32, 0)
	sun.light_energy = 1.15
	sun.light_color = Color(1.0, 0.78, 0.57)
	add_child(sun)

	var canopy_light := OmniLight3D.new()
	canopy_light.name = "GaragePracticalLight"
	canopy_light.position = Vector3(0, 5.8, 0.5)
	canopy_light.light_color = Color(1.0, 0.78, 0.52)
	canopy_light.light_energy = 1.3
	canopy_light.omni_range = 17.0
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
	hint.text = "Rear/right entrance → service bay → left-side exit."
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
	_set_status("Accepted %s — entering from rear/right, exiting forward at left side." % String(event["event_id"]))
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

func _add_box(parent: Node3D, node_name: String, position: Vector3, size: Vector3, color: Color, solid: bool = false) -> MeshInstance3D:
	var mesh_instance := MeshInstance3D.new()
	mesh_instance.name = node_name
	var box := BoxMesh.new()
	box.size = size
	mesh_instance.mesh = box
	mesh_instance.position = position
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = 0.88
	mesh_instance.material_override = material
	parent.add_child(mesh_instance)
	if solid:
		var static_body := StaticBody3D.new()
		static_body.name = "%sCollision" % node_name
		static_body.position = position
		var collision := CollisionShape3D.new()
		var collision_box := BoxShape3D.new()
		collision_box.size = size
		collision.shape = collision_box
		static_body.add_child(collision)
		parent.add_child(static_body)
	return mesh_instance
