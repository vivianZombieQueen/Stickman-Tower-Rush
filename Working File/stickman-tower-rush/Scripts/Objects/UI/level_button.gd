extends TextureButton


@export var level: String = "testLevel"



func _on_pressed() -> void:
	GlobalLoad.currentLevel = level
	
	get_tree().change_scene_to_file("res://Scenes/Main Scenes/level.tscn")
