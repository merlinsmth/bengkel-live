extends SceneTree

func _initialize() -> void:
	call_deferred("_capture")

func _capture() -> void:
	var garage = load("res://scenes/garage.tscn").instantiate()
	root.add_child(garage)
	for _frame in range(8):
		await process_frame
	garage._on_arrival_pressed()
	await create_timer(1.4).timeout
	var entry_result := _save_frame("garage-route-entry.png")
	await create_timer(1.0).timeout
	var service_result := _save_frame("garage-route-service-bay.png")
	await create_timer(4.3).timeout
	var exit_result := _save_frame("garage-route-exit.png")
	if entry_result == OK and service_result == OK and exit_result == OK:
		print("GARAGE_ROUTE_SCREENSHOTS=entry, service-bay, exit")
		quit(0)
	else:
		push_error("Could not save route screenshots. Entry=%d Service=%d Exit=%d" % [entry_result, service_result, exit_result])
		quit(1)

func _save_frame(file_name: String) -> int:
	var viewport_image := root.get_texture().get_image()
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path("res://artifacts"))
	return viewport_image.save_png("res://artifacts/%s" % file_name)
