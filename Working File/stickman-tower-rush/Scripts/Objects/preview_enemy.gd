extends Sprite2D


## holds all information needed for the preview
var enemyInfo: Dictionary = {
	"stickman" : {
		"unit" : preload("res://Scenes/Objects/Enemies/00_EnemyBasic.tscn"),
	}
}


## loads a copy of the stated enemy in a preview state
func loadInfo(enemy: String):
	var newPrev = enemyInfo[enemy]["unit"].instantiate()
	newPrev.preview()
	newPrev.animRand()
	add_child(newPrev)
	
	# hide sprite
	self_modulate = Color(1, 1, 1, 0)



## sets z order to y position (lower means appear above others)
func layer():
	z_index = position.y


## put preview in random location
func randomPlacement():
	global_position.x = randf_range(2100, 3000)
	global_position.y = randf_range(350, 1050)
