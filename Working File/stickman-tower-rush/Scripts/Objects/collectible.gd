extends Area2D


@export var collectibleType: int = 0

@export var collectibleValue: int = 0

@export var animType: int = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawnAnim()
	# appear on top
	reparent(get_node_or_null("/root/Level/playerViewport"))


func spawnAnim():
	match animType:
		_:
			$AnimationPlayer.play("spawnBounce")
			var tween = create_tween()
			tween.tween_property(self, "global_position", Vector2(global_position.x + randf_range(-50, 50), global_position.y), 0.5)


# runs if mouse passes over shape while left mouse button is clicked
func _input_event(viewport: Viewport, event: InputEvent, shape_idx: int) -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		# no longer pickable
		input_pickable = false
		# glides to position based on type of collectible
		match collectibleType:
			_:
				collectGlide(BattleData.energyHolderPos)

func collectGlide(position: Vector2):
	# tween to set position
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_QUAD)
	tween.tween_property(self, "global_position", position, 0.6)
	tween.tween_property($Icon, "self_modulate", Color(1, 1, 1, 0), 0.2)
	
	# run glide finish
	tween.tween_callback(self.glideFinish)

func glideFinish():
	# grants specified amount of specified collectible
	match collectibleType:
		_:
			BattleData.giveEnergy(collectibleValue)
	queue_free()
