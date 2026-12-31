extends Node
#------------------------------------------------------------------------------#
# Global Signals
signal party_updated
signal character_registered(profile_id: String)
signal pov_changed(new_pov: String)
#------------------------------------------------------------------------------#
# Variables
# Roster
var roster: Dictionary = {}
var active_party: Array[String] = ["Verit"] ## Key: [code]profile_id[/code] (String) -> Value: [CharacterData]
# Point of View
var active_pov: String = "Verit"
#------------------------------------------------------------------------------#
# Global Functions
# Register Character Duplicate
func register_character(template: CharacterData) -> CharacterData:
	if template == null || template.profile_id.is_empty():
		push_error("Party: Invalid CharacterData or Missing Profile_ID!")
		return template
	if !roster.has(template.profile_id):
		var active_dupe: CharacterData = template.duplicate(true)
		active_dupe.initialize_health()
		roster[template.profile_id] = active_dupe
		character_registered.emit(template.profile_id)
	return roster[template.profile_id]
# Party Management
# Add to Party
func party_add(profile_id: String) -> void:
	if !roster.has(profile_id):
		push_error("Party: Invalid Character Add [%s]!" % profile_id)
		return
	if !active_party.has(profile_id):
		active_party.append(profile_id)
		party_updated.emit()
# Remove from Party
func party_remove(profile_id: String) -> void:
	if !active_party.has(profile_id):
		push_error("Party: Invalid Character Removal [%s]!" % profile_id)
		return
	else:
		active_party.erase(profile_id)
		party_updated.emit()
# Set Point of View
func set_pov(profile_id: String, reset_pov: bool = true) -> void:
	if !roster.has(profile_id):
		push_error("Party: PoV Switched to Invalid Character [%s]!" % profile_id)
		return
	active_pov = profile_id
	if reset_pov:
		active_party = [profile_id]
		party_updated.emit()
	pov_changed.emit(active_pov)
#------------------------------------------------------------------------------#
# Global Helpers
# Get Character
func get_character(profile_id: String) -> CharacterData:
	return roster.get(profile_id, null)
# Get Point of View
func get_pov() -> CharacterData: return get_character(active_pov)
# Get Active Party
func get_party() -> Array[CharacterData]:
	var members: Array[CharacterData] = []
	for profile in active_party:
		var member = get_character(profile)
		if member != null: members.append(member)
	return members
