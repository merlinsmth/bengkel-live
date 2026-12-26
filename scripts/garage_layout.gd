extends RefCounted

# Spatial plan: one straight diagonal circulation axis from rear/right entry
# through the service bay to the separate left-side exit. Vehicle local +Z is forward.
const GARAGE_WIDTH := 36.0
const GARAGE_DEPTH := 30.0
const GARAGE_HALF_WIDTH := GARAGE_WIDTH * 0.5
const GARAGE_HALF_DEPTH := GARAGE_DEPTH * 0.5
const ROOF_UNDERSIDE_Y := 11.25
const ROOF_TOP_Y := 11.5
const CAMERA_POSITION := Vector3(12.0, 9.0, 10.0)
const CAMERA_TARGET := Vector3(4.5, 1.4, -10.5)
const CAMERA_FOV := 52.0
const SOLID_STRUCTURE_COUNT := 12

const REAR_WALL_Z := -14.85
const REAR_ENTRY_X_MIN := 5.0
const REAR_ENTRY_X_MAX := 13.0
const LEFT_WALL_X := -17.85
const LEFT_EXIT_Z_MIN := 8.0
const LEFT_EXIT_Z_MAX := 16.0

# All points lie on x + z = -6. The car keeps one heading throughout the route.
const ENTRY_POINT := Vector3(15.0, 0.12, -21.0)
const ENTRY_OPENING_POINT := Vector3(8.5, 0.12, -14.5)
const SERVICE_POINT := Vector3(0.0, 0.12, -6.0)
const EXIT_OPENING_POINT := Vector3(-17.5, 0.12, 11.5)
const EXIT_POINT := Vector3(-23.0, 0.12, 17.0)
const SERVICE_ROUTE_INDEX := 2
const VEHICLE_ROUTE: Array[Vector3] = [
	ENTRY_POINT,
	ENTRY_OPENING_POINT,
	SERVICE_POINT,
	EXIT_OPENING_POINT,
	EXIT_POINT
]
