extends Area2D


# the damage to deal
@export var dmg = 1

# unit parent
@export var unit: CharacterBody2D


func _on_body_entered(body: Node2D) -> void:
	if body.has_method("damage"):
		if body.lane == unit.lane:
			body.damage(dmg)
