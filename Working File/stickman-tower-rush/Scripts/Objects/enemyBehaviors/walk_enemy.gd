extends Node2D

# speed to move at
@export var speed = 1
# access unit to move and check state
@export var unit: CharacterBody2D


func _physics_process(delta: float) -> void:
	
	if unit.state == "walk":
		unit.velocity.x = speed * -1
		unit.move_and_slide()
