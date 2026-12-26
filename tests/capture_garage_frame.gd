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
	var collision_count := 0
	for child in garage.get_children():
		if child is StaticBody3D:
			collision_count += 1
	if collision_count < GarageLayout.SOLID_STRUCTURE_COUNT:
		push_error("Expected %d structural collision bodies; found %d." % [GarageLayout.SOLID_STRUCTURE_COUNT, collision_count])
		quit(1)
		return

	garage._on_arrival_pressed()
	garage.get_node("LocalSimulatorUI").visible = false
	var actor = await _wait_for_vehicle(garage, func(vehicle): return vehicle.state == VehicleActor.STATE_ENTERING and vehicle.route_segment_index >= 3 and vehicle.global_position.x < 3.0, 600)
	if actor == null:
		push_error("Timed out waiting for visible vehicle approach; no approach screenshot submitted.")
		quit(1)
		return
	var approach_result := _save_frame("02-vehicle-approach-entry.png")

	actor = await _wait_for_vehicle(garage, func(vehicle): return vehicle.state == VehicleActor.STATE_SERVICING, 600)
	if actor == null:
		push_error("Timed out waiting for service stage; no service screenshot submitted.")
		quit(1)
		return
	var full_result := _save_frame("01-full-interior-garage-with-vehicle.png")
	var service_result := _save_frame("03-vehicle-at-service-bay.png")

	actor = await _wait_for_vehicle(garage, func(vehicle): return vehicle.state == VehicleActor.STATE_LEAVING and vehicle.route_segment_index >= 5, 600)
	if actor == null:
		push_error("Timed out waiting for forward departure stage; no departure screenshot submitted.")
		quit(1)
		return
	var departure_result := _save_frame("04-vehicle-forward-departure.png")

	actor = await _wait_for_vehicle(garage, func(vehicle): return vehicle.state == VehicleActor.STATE_LEAVING and vehicle.route_segment_index >= 6 and vehicle.global_position.x < -9.0, 600)
	if actor == null:
		push_error("Timed out waiting for separate side-exit stage; no exit screenshot submitted.")
		quit(1)
		return
	var exit_result := _save_frame("05-vehicle-separate-side-exit.png")
	if [full_result, approach_result, service_result, departure_result, exit_result].has(FAILED):
		push_error("One or more route-stage screenshots could not be saved.")
		quit(1)
		return
	print("GARAGE_CAMERA_INTERIOR_ASSERTION=PASS")
	print("GARAGE_STRUCTURAL_COLLISION_BODIES=%d" % collision_count)
	print("PORTRAIT_GARAGE_SCREENSHOTS=full_with_vehicle,approach,service,forward_departure,separate_exit")
	quit(0)

func _camera_is_inside_garage(camera: Camera3D) -> bool:
	return camera.position.x > 0.0 and camera.position.x < GarageLayout.GARAGE_HALF_WIDTH \
		and camera.position.z > 0.0 and camera.position.z < GarageLayout.GARAGE_HALF_DEPTH \
		and camera.position.y < GarageLayout.ROOF_UNDERSIDE_Y

func _wait_for_vehicle(garage: Node, predicate: Callable, max_frames: int):
	for _frame in range(max_frames):
		await process_frame
		var vehicle = garage.get("_active_vehicle")
		if is_instance_valid(vehicle) and predicate.call(vehicle):
			return vehicle
	return null

func _save_frame(file_name: String) -> int:
	var viewport_image := root.get_texture().get_image()
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path("res://artifacts"))
	return viewport_image.save_png("res://artifacts/%s" % file_name)
