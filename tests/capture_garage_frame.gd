extends SceneTree

func _initialize() -> void:
	call_deferred("_capture")

func _capture() -> void:
	var garage = load("res://scenes/garage.tscn").instantiate()
	root.add_child(garage)
	for _frame in range(8):
		await process_frame
	garage._on_arrival_pressed()
	await create_timer(0.45).timeout
	var approach_result := _save_frame("portrait-vehicle-approach.png")
	await create_timer(2.0).timeout
	var service_result := _save_frame("portrait-vehicle-service.png")
	await create_timer(3.8).timeout
	var departure_result := _save_frame("portrait-vehicle-departure.png")
	await create_timer(2.0).timeout
	var exit_result := _save_frame("portrait-vehicle-exit.png")
	if approach_result == OK and service_result == OK and departure_result == OK and exit_result == OK:
		print("PORTRAIT_GARAGE_SCREENSHOTS=approach,service,departure,exit")
		quit(0)
	else:
		push_error("Could not save portrait route screenshots. Approach=%d Service=%d Departure=%d Exit=%d" % [approach_result, service_result, departure_result, exit_result])
		quit(1)

func _save_frame(file_name: String) -> int:
	var viewport_image := root.get_texture().get_image()
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path("res://artifacts"))
	return viewport_image.save_png("res://artifacts/%s" % file_name)
