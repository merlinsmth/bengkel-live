extends SceneTree

func _initialize() -> void:
	call_deferred("_capture")

func _capture() -> void:
	var garage = load("res://scenes/garage.tscn").instantiate()
	root.add_child(garage)
	for _frame in range(5):
		await process_frame
	var viewport_image := root.get_viewport().get_texture().get_image()
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path("res://artifacts"))
	var result := viewport_image.save_png("res://artifacts/garage-route-inspection.png")
	if result == OK:
		print("GARAGE_ROUTE_SCREENSHOT=artifacts/garage-route-inspection.png")
		quit(0)
	else:
		push_error("Could not save garage route screenshot. Error code: %d" % result)
		quit(1)
