extends SceneTree

const GarageLayout = preload("res://scripts/garage_layout.gd")
const VehicleActor = preload("res://scripts/vehicles/vehicle_actor.gd")

func _initialize() -> void:
	call_deferred("_capture")

func _capture() -> void:
	var garage = load("res://scenes/garage.tscn").instantiate()
	root.add_child(garage)
	for _frame in range(10):
		await process_frame
	var camera: Camera3D = garage.get_node("InteriorThreeQuarterCamera")
	if not _camera_is_inside_garage(camera):
		push_error("Camera is not inside the garage footprint and beneath the canopy.")
		quit(1)
		return
	var viewport_size := get_root().get_visible_rect().size
	var service_screen := camera.unproject_position(GarageLayout.SERVICE_POINT)
	var entry_screen := camera.unproject_position(GarageLayout.ENTRY_OPENING_POINT)
	if camera.is_position_behind(GarageLayout.SERVICE_POINT) or not _inside_view(service_screen, viewport_size):
		push_error("Service bay center is outside the portrait camera frame.")
		quit(1)
		return
	if camera.is_position_behind(GarageLayout.ENTRY_OPENING_POINT) or not _inside_view(entry_screen, viewport_size):
		push_error("Rear/right entrance is outside the portrait camera frame.")
		quit(1)
		return
	var collision_count := 0
	for child in garage.get_children():
		if child is StaticBody3D:
			collision_count += 1
	if collision_count != GarageLayout.SOLID_STRUCTURE_COUNT:
		push_error("Expected %d structural collision bodies; found %d." % [GarageLayout.SOLID_STRUCTURE_COUNT, collision_count])
		quit(1)
		return
	garage.get_node("LocalSimulatorUI").visible = false
	var full_result := await _save_frame("01-full-workshop-interior.png")
	garage._on_arrival_pressed()

	var actor = await _wait_for_vehicle(garage, func(vehicle): return vehicle.state == VehicleActor.STATE_ENTERING and vehicle.global_position.x < 13.0 and vehicle.global_position.x > 9.0, 600)
	if actor == null:
		push_error("Timed out waiting for rear/right approach; screenshot omitted.")
		quit(1)
		return
	var approach_result := await _save_frame("02-rear-right-approach.png")

	actor = await _wait_for_vehicle(garage, func(vehicle): return vehicle.state == VehicleActor.STATE_ENTERING and vehicle.global_position.x < 7.0 and vehicle.global_position.x > 1.0, 600)
	if actor == null:
		push_error("Timed out waiting for vehicle inside entry corridor; screenshot omitted.")
		quit(1)
		return
	var entering_result := await _save_frame("03-entering-workshop.png")

	actor = await _wait_for_vehicle(garage, func(vehicle): return vehicle.state == VehicleActor.STATE_SERVICING, 600)
	if actor == null:
		push_error("Timed out waiting for service stage; screenshot omitted.")
		quit(1)
		return
	var service_result := await _save_frame("04-correct-service-bay-position.png")

	actor = await _wait_for_vehicle(garage, func(vehicle): return vehicle.state == VehicleActor.STATE_LEAVING and vehicle.global_position.x < -7.0 and vehicle.global_position.x > -16.0, 600)
	if actor == null:
		push_error("Timed out waiting for forward departure stage; screenshot omitted.")
		quit(1)
		return
	var departure_result := await _save_frame("05-forward-departure.png")

	actor = await _wait_for_vehicle(garage, func(vehicle): return vehicle.state == VehicleActor.STATE_LEAVING and vehicle.global_position.x < -19.0, 600)
	if actor == null:
		push_error("Timed out waiting for separate left-side exit; screenshot omitted.")
		quit(1)
		return
	var exit_result := await _save_frame("06-separate-left-side-exit.png")

	var results := [full_result, approach_result, entering_result, service_result, departure_result, exit_result]
	if results.has(FAILED):
		push_error("One or more route-stage screenshots could not be saved.")
		quit(1)
		return
	print("GARAGE_CAMERA_INSIDE_UNDER_CANOPY=PASS")
	print("GARAGE_SERVICE_AND_ENTRY_WITHIN_PORTRAIT_FRAME=PASS")
	print("GARAGE_STRUCTURAL_COLLISION_BODIES=%d" % collision_count)
	print("PORTRAIT_GARAGE_SCREENSHOTS=full,approach,entering,service,departure,separate_exit")
	quit(0)

func _inside_view(point: Vector2, viewport_size: Vector2) -> bool:
	return point.x >= 0.0 and point.x <= viewport_size.x and point.y >= 0.0 and point.y <= viewport_size.y

func _camera_is_inside_garage(camera: Camera3D) -> bool:
	return camera.position.x > 0.0 and camera.position.x < GarageLayout.GARAGE_HALF_WIDTH 		and camera.position.z > 0.0 and camera.position.z < GarageLayout.GARAGE_HALF_DEPTH 		and camera.position.y < GarageLayout.ROOF_UNDERSIDE_Y and camera.position.y > 4.0

func _wait_for_vehicle(garage: Node, predicate: Callable, max_frames: int):
	for _frame in range(max_frames):
		await process_frame
		var vehicle = garage.get("_active_vehicle")
		if is_instance_valid(vehicle) and predicate.call(vehicle):
			return vehicle
	return null

func _save_frame(file_name: String) -> int:
	await RenderingServer.frame_post_draw
	var viewport_image := root.get_texture().get_image()
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path("res://artifacts"))
	return viewport_image.save_png("res://artifacts/%s" % file_name)
