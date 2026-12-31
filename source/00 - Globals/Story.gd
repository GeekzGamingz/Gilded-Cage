extends Node
#------------------------------------------------------------------------------#
# Global Signals
signal flag_changed(flag_name: String, new_value: Variant)
signal flag_removed(flag_name: String)
#------------------------------------------------------------------------------#
# Variables
var world_flags: Dictionary = {} ## Key: [code]flag_name[/code] (String) -> Value: (bool), (int), or (String)
#------------------------------------------------------------------------------#
# Globals Functions
# Set/Overwrite Flag
func set_flag(flag_name: String, value: Variant = true) -> void:
	if flag_name.is_empty():
		push_error("Story: Attempted to Set Flag with Empty Name!")
		return
	world_flags[flag_name] = value
	flag_changed.emit(flag_name, value)
# Incremental Flag
func add_flag_value(flag_name: String, value: int = 1) -> int:
	if flag_name.is_empty():
		push_error("Story: Attempted to Alter Flag with Empty Name!")
		return 0
	var current: int = int(world_flags.get(flag_name, 0))
	var updated: int = current + value
	world_flags[flag_name] = updated
	flag_changed.emit(flag_name, updated)
	return updated
# Remove Flag
func clear_flag(flag_name: String) -> void:
	if world_flags.has(flag_name):
		world_flags.erase(flag_name)
		flag_removed.emit(flag_name)
#------------------------------------------------------------------------------#
# Global Helpers
# Get Flags
func get_flag(flag_name: String, default_value: Variant = false) -> Variant:
	return world_flags.get(flag_name, default_value)
# Get Has Bool
func has_flag(flag_name: String) -> bool:
	return world_flags.has(flag_name)
# Get Flag Check Bool
func check_flag(flag_name: String) -> bool:
	return bool(world_flags.get(flag_name, false))
