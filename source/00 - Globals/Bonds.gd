extends Node
#------------------------------------------------------------------------------#
# Global Signals
signal bond_changed(actor: String, target: String, bond: String, new_value: int)
signal trust_exploited(actor: String, target: String, severity: int)
#------------------------------------------------------------------------------#
# Global Enumerations
enum BondTier {
	HOSTILE, # -20 to -16 (+1 Damage Die)
	HATED, # -15 to -11 (-1 Difficulty to Attack)
	RESENTED, # -10 to -6 (Negative Dialogue Options)
	NEUTRAL, # -5 to 5
	VALUED, # 6 - 10 (Positive Dialogue Options)
	RESPECTED, # 11 - 15 (Combat Synergies; +1 Difficulty to Attack)
	LOYAL # 16 - 20 (Romance; -1 Damage Die (Minimum 1)
}
#------------------------------------------------------------------------------#
# Global Variables
var bonds: Dictionary = {} ## Nested: bonds[actor][target] = {"connection": 0, "appeal": 0, "trust": 0}
#------------------------------------------------------------------------------#
# Global Functions
# Set Single Bond Type (Connection, Appeal, or Trust)
func set_bond(actor: String, target: String, bond: String, value: int) -> int:
	if actor.is_empty() || target.is_empty():
		push_error("Bonds: Missing Required Actor or Target!")
		return 0
	var link: Dictionary = _setget_link(actor, target)
	var bond_index: String = bond.to_lower()
	if !link.has(bond_index):
		push_error("Bonds: Invalid Bond Type [%s]!" % bond_index)
		return 0
	link[bond_index] = clampi(link[bond_index] + value, -15, 15)
	bond_changed.emit(actor, target, bond_index, link[bond_index])
	return link[bond_index]
# Exploit Trust ( ˶°ㅁ°) !! (Does Not Affect Appeal)
func exploit_trust(actor: String, target: String, severity: int = 1) -> void:
	var penalty: int = maxi(severity, 1)
	set_bond(actor, target, "trust", -ceili(penalty * 1.5))
	set_bond(actor, target, "connection", -penalty)
	trust_exploited.emit(actor, target, penalty)
#------------------------------------------------------------------------------#
# Global Helpers
# Get Bond
func get_bond(actor: String, target: String) -> Dictionary: return _setget_link(actor, target).duplicate()
# Get Type
func get_type(actor: String, target: String, type: String) -> int:
	var link: Dictionary = _setget_link(actor, target)
	return link.get(type.to_lower(), 0)
# Get Bond Tier
func get_tier(actor: String, target: String) -> BondTier:
	var link: Dictionary = _setget_link(actor, target)
	# Average of Connection & Trust with Appearance Adding to Total
	var depth: float = ((link["connection"] + link["trust"]) / 2.0) + link["appeal"]
	if depth <= -16: return BondTier.HOSTILE
	elif depth <= -11: return BondTier.HATED
	elif depth <= -6: return BondTier.RESENTED
	elif depth <= 5: return BondTier.NEUTRAL
	elif depth <= 10: return BondTier.VALUED
	elif depth <= 15: return BondTier.RESPECTED
	return BondTier.LOYAL
# Get Synergy Check Bool
func check_synergy(actor: String, target: String) -> bool:
	return get_tier(actor, target) >= BondTier.RESPECTED
# Check Difficulty Bonus/Penalty
func check_diff(actor: String, target: String) -> int:
	var tier = get_tier(actor,target)
	if tier <= BondTier.HATED: return -1
	if tier >= BondTier.RESPECTED: return +1
	return 0
# Check Dice Bonus/Penalty
func check_dice(actor: String, target: String) -> int:
	var tier = get_tier(actor, target)
	if tier <= BondTier.HOSTILE: return +1
	elif tier >= BondTier.LOYAL: return -1
	return 0
#------------------------------------------------------------------------------#
# Internals
# Set/Get Link
func _setget_link(actor: String, target: String) -> Dictionary:
	if !bonds.has(actor): bonds[actor] = {}
	if !bonds[actor].has(target):
		bonds[actor][target] = {
			"connection": 0, # Modified by Dialogue Choices
			"appeal": 0, # Modified by Appearance/Fashion
			"trust": 0, # Modified by Quests/Actions
		}
	return bonds[actor][target]
