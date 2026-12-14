extends Node2D

# speed to move at
@export var speed = 1
# access unit to move and check state
@export var unit: CharacterBody2D


## if unit is in the walk state, then move foward by the set speed
func _physics_process(delta: float) -> void:
	
	if unit.state == "walk":
		unit.velocity.x = speed
		unit.move_and_slide()
