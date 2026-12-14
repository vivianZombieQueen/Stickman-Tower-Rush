extends CharacterBody2D


## how fast the unit followsthe mouse
const MOUSESPEED = 500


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


## run when loaded
func _ready() -> void:
	anim.animation_finished.connect(animFinish)


## runs every frame
func _physics_process(delta: float) -> void:
	
	# if state is summon, follow mouse
	if state == "summon":
		global_position = get_global_mouse_position()
		
		# set y position to be a multiple of 333
		global_position.y = round(global_position.y / 300) * 333
		
		# cap the y position
		if global_position.y < 333:
			global_position.y = 333
		if global_position.y > 999:
			global_position.y = 999


## detects player input
func _input(event: InputEvent) -> void:
	
	## if in summon state, check for a click to awaken the unit
	if state == "summon":
		if event.is_action_pressed(&"summonUnit"):
			awaken()


## updates the current state to a new state
## defaults to walking state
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
## if HP < 1 enter dead state
func damage(dmg):
	health -= dmg
	
	if health < 1:
		updateState("dead")
		
		hitbox.set_deferred("disabled", true)


## puts the unit in the summon state and disables collision
func summon():
	# ensures rendering above everything else
	lane = 99
	
	updateState("summon")
	$UnitHitbox.set_deferred("disabled", true)
	anim.play("idle")


## puts the unit into walking state and enables collision
# also sets lane based off of y position
func awaken():
	updateState("idle")
	$UnitHitbox.set_deferred("disabled", false)
	
	lane = global_position.y / 333
	
	updateZ()


## sets z index to the lane
func updateZ():
	z_index = lane
