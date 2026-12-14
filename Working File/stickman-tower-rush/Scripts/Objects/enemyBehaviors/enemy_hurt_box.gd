extends Area2D


# the damage to deal
@export var dmg = 1



func _on_body_entered(body: Node2D) -> void:
	if body.has_method("damage"):
		body.damage(dmg)
