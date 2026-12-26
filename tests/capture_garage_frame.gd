extends SceneTree

func _initialize() -> void:
	call_deferred("_capture")

func _capture() -> void:
	var garage = load("res://scenes/garage.tscn").instantiate()
	root.add_child(garage)
	for _frame in range(8):
		await process_frame
	garage._on_arrival_pressed()
	await create_timer(2.4).timeout
	var service_result := _save_frame("garage-route-service-bay.png")
	await create_timer(3.4).timeout
	var exit_result := _save_frame("garage-route-exit.png")
	if service_result == OK and exit_result == OK:
		print("GARAGE_ROUTE_SCREENSHOTS=artifacts/garage-route-service-bay.png, artifacts/garage-route-exit.png")
		quit(0)
	else:
		push_error("Could not save garage route screenshots. Service=%d Exit=%d" % [service_result, exit_result])
		quit(1)

func _save_frame(file_name: String) -> int:
	var viewport_image := root.get_texture().get_image()
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path("res://artifacts"))
	return viewport_image.save_png("res://artifacts/%s" % file_name)
