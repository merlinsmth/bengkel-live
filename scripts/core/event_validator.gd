class_name EventValidator
extends RefCounted

const SCHEMA_VERSION := "1.0"
const ACTIVE_SOURCE := "simulation"
const VEHICLE_ARRIVAL := "vehicle_arrival"

static func validate_vehicle_arrival(event: Variant) -> Dictionary:
	if typeof(event) != TYPE_DICTIONARY:
		return _reject("Envelope must be a Dictionary.")

	var required_fields := ["schema_version", "event_id", "event_type", "timestamp", "source", "payload"]
	for field in required_fields:
		if not event.has(field):
			return _reject("Missing required field: %s" % field)

	if typeof(event["schema_version"]) != TYPE_STRING or event["schema_version"] != SCHEMA_VERSION:
		return _reject("Unsupported schema_version.")
	if typeof(event["event_id"]) != TYPE_STRING or String(event["event_id"]).strip_edges().is_empty():
		return _reject("event_id must be a non-empty string.")
	if typeof(event["event_type"]) != TYPE_STRING or event["event_type"] != VEHICLE_ARRIVAL:
		return _reject("event_type is not supported by this prototype path.")
	if typeof(event["timestamp"]) != TYPE_INT:
		return _reject("timestamp must be an integer in milliseconds.")
	if typeof(event["source"]) != TYPE_STRING or event["source"] != ACTIVE_SOURCE:
		return _reject("Only source=simulation is active in this local simulator.")
	if typeof(event["payload"]) != TYPE_DICTIONARY:
		return _reject("payload must be an object.")

	var payload: Dictionary = event["payload"]
	for field in ["vehicle_id", "viewer_id", "display_name_raw", "display_name_safe"]:
		if not payload.has(field) or typeof(payload[field]) != TYPE_STRING or String(payload[field]).strip_edges().is_empty():
			return _reject("payload.%s must be a non-empty string." % field)

	return {"accepted": true, "reason": "Valid vehicle_arrival envelope."}

static func _reject(reason: String) -> Dictionary:
	return {"accepted": false, "reason": reason}
