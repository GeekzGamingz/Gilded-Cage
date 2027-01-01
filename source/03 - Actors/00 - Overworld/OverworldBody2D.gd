extends CharacterBody2D
class_name OverworldBody2D
#------------------------------------------------------------------------------#
# Variables
# Bools
var moving: bool = false
# Vectors
var direction: Vector2 = Vector2.ZERO
var grid_direction: Vector2 = Vector2.ZERO
# Exported Variables
@export var speed: float = 0.35
@export var delay: float = 0.1
# OnReady Variables
@onready var fsm: Node2D = $Scripts/StateMachine
#------------------------------------------------------------------------------#
# Functions
# Custom Functions
# Movement
func move_direction() -> void: pass # Overwritten by Inherited Scene
func apply_movement(input_direction: Vector2) -> void:
	# Stop if Already Moving
	if moving || input_direction == Vector2.ZERO: return
	# Check Input Direction
	var movement = Vector2.ZERO
	if input_direction.y > 0: movement = Vector2.DOWN
	elif input_direction.y < 0: movement = Vector2.UP
	elif input_direction.x > 0: movement = Vector2.RIGHT
	elif input_direction.x < 0: movement = Vector2.LEFT
	# Assign Values
	grid_direction = movement
	moving = true
	var new_position = global_position + (grid_direction * Globals.TILE_SIZE_OW)
	#Tween Position
	var tween = create_tween()
	tween.tween_property(self, "position", new_position, speed).set_trans(Tween.TRANS_LINEAR)
	#Tween Callbacks
	tween.tween_callback(func(): grid_direction = Vector2.ZERO).set_delay(delay)
	tween.tween_callback(func(): moving = false)
	
