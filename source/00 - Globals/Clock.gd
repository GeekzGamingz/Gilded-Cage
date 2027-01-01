extends Node
#------------------------------------------------------------------------------#
# Global Signals
signal time_advanced(day_name: String, time_name: String)
signal day_changed(day_index: int, day_name: String)
#------------------------------------------------------------------------------#
# Global Enumerations
enum TimeSlot {
	MIDNIGHT, WITCHING_HOUR, TRANQUIL_HOUR, 
	EARLY_MORNING, MORNING, LATE_MORNING, 
	NOON, AFTERNOON, LATE_AFTERNOON,
	EARLY_EVENING, EVENING, LATE_EVENING 
}
#------------------------------------------------------------------------------#
# Variables
# Timeline
var weekday: Array[String] = [
	"Thursday", "Friday", "Saturday", "Sunday", "Monday", "Tuesday", "Wednesday"
]
var current_day: int = 0 # Thursday
var current_time: TimeSlot = TimeSlot.EARLY_EVENING
#------------------------------------------------------------------------------#
# Global Functions
# Custom Global Functions
# Time Economy
func advance_time(blocks: int = 1) -> void: # One Block = 2 Hours
	var total_blocks: int = TimeSlot.size() # Default = 12
	for block in range(blocks):
		var next_block: int = int(current_time) + 1
		if next_block >= total_blocks:
			current_time = TimeSlot.MIDNIGHT
			current_day = mini(current_day + 1, weekday.size() - 1)
			day_changed.emit(current_day, get_weekday())
		else: current_time = next_block as TimeSlot
	time_advanced.emit(get_weekday(), get_time())
#------------------------------------------------------------------------------#
# Global Helpers
# Get Weekday String
func get_weekday() -> String: return weekday[clampi(current_day, 0, weekday.size() - 1)]
# Get Time String
func get_time() -> String: return TimeSlot.keys()[current_time].capitalize()
# Get Nighttime Bool
func is_nighttime() -> bool:
	if current_time < TimeSlot.EARLY_MORNING || current_time >= TimeSlot.EVENING: return true
	return false
