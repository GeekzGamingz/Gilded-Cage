#Inherits StateMachine Code
extends StateMachine
class_name OverworldBodyFSM
#------------------------------------------------------------------------------#
#Variables
#OnReady Variables
@onready var actor: OverworldBody2D = get_node("../..")
@onready var state_output: Label = actor.get_node("Outputs/StateOutput")
#------------------------------------------------------------------------------#
#Ready
func _ready() -> void:
	#Add States
	state_add("idle")
	state_add("walk_north")
	state_add("walk_south")
	state_add("walk_west")
	state_add("walk_east")
	call_deferred("state_set", states.idle)
#------------------------------------------------------------------------------#
#State Label
func _process(_delta: float) -> void:
	state_output.text = str(states.keys()[state])
#------------------------------------------------------------------------------#
#State Machine
#State Logistics
func state_logic(_delta):
	if !actor.moving:
		actor.move_direction()
		actor.apply_movement(actor.direction)
	match(state):
		states.idle: pass
#State Transitions
@warning_ignore("unused_parameter")
func transitions(delta):
	#if actor.moving: return null
	if actor.direction == Vector2.ZERO:
		if state != states.idle: return states.idle
		return null
	match(state):
		#Idle
		states.idle: pass
		#Walk
		states.walk_north: pass
		states.walk_south: pass
		states.walk_west: pass
		states.walk_east: pass
	return map_move()
#Enter State
@warning_ignore("unused_parameter")
func state_enter(new_state, old_state):
	match(new_state):
		states.idle: pass
		states.walk_north: actor.moving = true
		states.walk_south: actor.moving = true
		states.walk_west: actor.moving = true
		states.walk_east: actor.moving = true
#Exit State
@warning_ignore("unused_parameter")
func state_exit(old_state, new_state):
	match(old_state):
		states.idle: pass
#------------------------------------------------------------------------------#
func map_move():
	if actor.direction.y < 0: return states.walk_north
	elif actor.direction.y > 0: return states.walk_south
	elif actor.direction.x < 0: return states.walk_west
	elif actor.direction.x > 0: return states.walk_east
	return states.idle
