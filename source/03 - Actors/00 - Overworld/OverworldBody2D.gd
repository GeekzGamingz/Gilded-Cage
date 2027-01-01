extends CharacterBody2D
class_name OverworldBody2D
#------------------------------------------------------------------------------#
# Variables
# Bools
var grid_direction: Vector2 = Vector2.ZERO
var moving: bool = false
# Exported Variables
@export var speed: float = 0.35
@export var delay: float = 0.1
# OnReady Variables
@onready var fsm: Node2D = $Scripts/StateMachine
#------------------------------------------------------------------------------#
# Functions
# Custom Functions
func apply_movement(direction: Vector2) -> void:
	var movement = Vector2.ZERO
	if direction.y > 0: movement = Vector2.DOWN
	elif direction.y < 0: movement = Vector2.UP
	elif direction.x > 0: movement = Vector2.RIGHT
	elif direction.x < 0: movement = Vector2.LEFT
	grid_direction = movement
	var new_position = global_position + (grid_direction * Globals.TILE_SIZE_OW)
	#Tween Position
	var tween = create_tween()
	tween.tween_property(self, "position", new_position, speed).set_trans(Tween.TRANS_LINEAR)
	#Tween Callbacks
	tween.tween_callback(func(): grid_direction = Vector2.ZERO).set_delay(delay)
	tween.tween_callback(func(): moving = false)
	
