extends CharacterBody2D

## default HP set here
@export var health = 10
## access AnimationPlayer to properly update animations
@export var anim: AnimationPlayer
## access collision to disable on death
@export var hitbox: CollisionShape2D
## current lane
@export var lane: int = 1


## current state
var state: String = ""


func _ready() -> void:
	anim.animation_finished.connect(animFinish)
	


func updateState(newState: String = "walk"):
	updateZ()
	
	## only update state if not the same as current state
	if newState != state:
		state = newState
		
		## if the animation exists play it
		if anim.has_animation(newState):
			anim.play(newState)
		
		## else reset the animations
		else:
			anim.play("RESET")
			
			print("FAILED " + newState)


## runs when animations are finished
func animFinish(animation):
	
	# if dead, destroy self
	if state == "dead":
		queue_free()


## remove HP
# if HP < 1 enter dead state
func damage(dmg):
	health -= dmg
	
	if health < 1:
		updateState("dead")
		
		hitbox.set_deferred("disabled", true)


## sets z index to the lane
func updateZ():
	z_index = lane


## places the unit in a specified lane with slightly random x offset
# 0 for random lane
# start in idle animation
func summon(summonLane: int = 0):
	global_position.x = randf_range(1970.0, 2225.0)
	
	if summonLane == 0:
		lane = randi_range(1, 3)
	else:
		lane = summonLane
	
	global_position.y = 333 * lane
	
	updateState("idle")


## sets the unit into a preview state and play the idle animation
func preview():
	updateState("preview")
	anim.play("idle")


## slightly randomizes animation position
func animRand():
	anim.seek(randf_range(0, anim.current_animation_length))
	anim.speed_scale = randf_range(0.8, 1)
