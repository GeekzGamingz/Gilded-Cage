extends OverworldBody2D
#------------------------------------------------------------------------------#
#Functions
#Ready Function
func _ready() -> void:
	#Snap to Grid
	position = position.snapped(Vector2.ONE * Globals.TILE_SIZE_OW)
	position -= Vector2.ONE * (float(Globals.TILE_SIZE_OW) / 2)
#------------------------------------------------------------------------------#
#Custom Functions
#Player Direction
func move_direction() -> void:
	direction = Vector2(
		Input.get_axis("move_left", "move_right"),
		Input.get_axis("move_up", "move_down")
	)
