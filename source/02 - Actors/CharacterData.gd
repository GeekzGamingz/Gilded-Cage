class_name CharacterData
extends Resource
#------------------------------------------------------------------------------#
# Enumerations
# Splat Index
enum SplatID {
	MORTAL, AWAKENED, EMBRACED, FAE, IMBUED, PLAGUED, SHIFTER, SPIRIT
}
# Faction Index
enum FactionID {
	HUMANITY, CAMARILLA, HUNTER_CELLS, GAROU_FERA, PENTEX,
	SPIRITS, TECHNOCRACY, TRADITIONS, TROILE, UNAFFILIATED
}
# Damage Index
enum DamageID {
	NONE, BASHING, LETHAL, AGGRAVATED
}
#------------------------------------------------------------------------------#
# Variables
# Exported Variables
# Profile
@export_group("Profile") ## Profile & Characteristics
@export var profile_id: String = ""
@export var display_name: String = ""
@export var splat: SplatID = SplatID.MORTAL
@export var faction: FactionID = FactionID.HUMANITY
@export var is_playable: bool = false
@export var portrait: Texture2D
# Attributes
@export_group("Attributes") ## Core Attribute Rankings (0 - 10)
@export_range(0, 10, 1, "prefer_slider") var strength: int = 2
@export_range(0, 10, 1, "prefer_slider") var dexterity: int = 2
@export_range(0, 10, 1, "prefer_slider") var stamina: int = 2
@export_range(0, 10, 1, "prefer_slider") var charisma: int = 2
@export_range(0, 10, 1, "prefer_slider") var manipulation: int = 2
@export_range(0, 10, 1, "prefer_slider") var appearance: int = 2
@export_range(0, 10, 1, "prefer_slider") var perception: int = 2
@export_range(0, 10, 1, "prefer_slider") var intelligence: int = 2
@export_range(0, 10, 1, "prefer_slider") var wits: int = 2
# Abilities
@export_group("Abilities") ## Abilities; Talents, Skills, & Knowledges
@export_subgroup("Talents") ## Talent Rankings (0 - 10)
@export_range(0, 10, 1, "prefer_slider") var alertness: int = 0
@export_range(0, 10, 1, "prefer_slider") var athletics: int = 0
@export_range(0, 10, 1, "prefer_slider") var awareness: int = 0
@export_range(0, 10, 1, "prefer_slider") var brawl: int = 0
@export_range(0, 10, 1, "prefer_slider") var empathy: int = 0
@export_range(0, 10, 1, "prefer_slider") var expression: int = 0
@export_range(0, 10, 1, "prefer_slider") var intimidation: int = 0
@export_range(0, 10, 1, "prefer_slider") var leadership: int = 0
@export_range(0, 10, 1, "prefer_slider") var streetwise: int = 0
@export_range(0, 10, 1, "prefer_slider") var subterfuge: int = 0
# Skills
@export_subgroup("Skills") ## Skill Rankings (0 - 10)
@export_range(0, 10, 1, "prefer_slider") var animal_ken: int = 0
@export_range(0, 10, 1, "prefer_slider") var crafts: int = 0
@export_range(0, 10, 1, "prefer_slider") var drive: int = 0
@export_range(0, 10, 1, "prefer_slider") var etiquette: int = 0
@export_range(0, 10, 1, "prefer_slider") var firearms: int = 0
@export_range(0, 10, 1, "prefer_slider") var larceny: int = 0
@export_range(0, 10, 1, "prefer_slider") var melee: int = 0
@export_range(0, 10, 1, "prefer_slider") var performance: int = 0
@export_range(0, 10, 1, "prefer_slider") var stealth: int = 0
@export_range(0, 10, 1, "prefer_slider") var survival: int = 0
# Knowledges
@export_subgroup("Knowledges") ## Knowledge Rankings (0 - 10)
@export_range(0, 10, 1, "prefer_slider") var academics: int = 0
@export_range(0, 10, 1, "prefer_slider") var computer: int = 0
@export_range(0, 10, 1, "prefer_slider") var finance: int = 0
@export_range(0, 10, 1, "prefer_slider") var investigation: int = 0
@export_range(0, 10, 1, "prefer_slider") var law: int = 0
@export_range(0, 10, 1, "prefer_slider") var medicine: int = 0
@export_range(0, 10, 1, "prefer_slider") var occult: int = 0
@export_range(0, 10, 1, "prefer_slider") var politics: int = 0
@export_range(0, 10, 1, "prefer_slider") var science: int = 0
@export_range(0, 10, 1, "prefer_slider") var technology: int = 0
# Gauges
@export_group("Gauges") ## Guages
# Health
@export var health_levels: int = 7
var health_track: Array[DamageID] = []
# Willpower
@export_range(0, 10, 1, "prefer_slider") var willpower: int = 5
@export_range(0, 10, 1, "prefer_slider") var willpower_spent: int = 0
# Fuel
@export_enum(
	"None", "Blood", "Conviction", "Corpus", "Glamour", "Gnosis", "Pathos", "Quintessence"
) var fuel_name: String = "None"
@export_range(0, 10, 1, "prefer_slider") var fuel: int = 5
@export_range(0, 10, 1, "prefer_slider") var fuel_spent: int = 0
# Backlash
@export_enum(
	"None", "Fetter", "Static", "Paradox", "Frenzy", "Rötschreck", "Banality"
) var backlash_name: String = "None"
@export_range(0, 10, 1, "prefer_slider") var backlash: int = 5
@export_range(0, 10, 1, "prefer_slider") var backlash_accrued: int = 0
#------------------------------------------------------------------------------#
# Functions
# Initialize Health
func initialize_health() -> void:
	health_track.clear()
	for i in range(health_levels):
		health_track.append(DamageID.NONE)
# Get Wound Penalty
func get_wound_penalty() -> int:
	var marked: int = 0
	for level in health_track:
		if level != DamageID.NONE: marked += 1
	if marked <= 1: return 0
	elif marked <= 3: return -1
	elif marked <= 5: return -2
	elif marked == 6: return -5
	return -99 # Incapacitated
