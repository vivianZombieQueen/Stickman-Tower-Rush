extends Node2D

# access unit to set state
@export var unit: CharacterBody2D

# the initial min and max waiting times
# negative min means ignore min
@export var initialWaitMin: float = -1
@export var initialWaitMax: float = 5

# min and max normal waiting times
# negative min means ignore min
@export var waitMin: float = 15
@export var waitMax: float = 17

# state necessary for summoning
@export var requiredState: String = "idle"

# access to animation player
@export var anim: AnimationPlayer

# frame of anim to summon on
# negative means end of animation
@export var frameSummon: float = -1

# object to summon
@export var summonObject: PackedScene = preload("res://Scenes/Objects/Units/00_BasicStickman.tscn")

# func to trigger on summoned object
@export var objectFunc: String = "awaken"

# variables to modify in the summoned unit
@export var variableModifications: Dictionary

# how much to offset the summoned object
@export var offsetX: float = 0
@export var offsetY: float = 0

# min and max X pos randomness
@export var minX: float = 0
@export var maxX: float = 0
# same but Y pos randomness
@export var minY: float = 0
@export var maxY: float = 0

# whether or not the unit will summon as soon as they are in the necessary state
var summonReady: bool = false


# whether or not wait time is currently going
var waiting: bool = false


# sets the initial wait time
func _ready() -> void:
	if initialWaitMin < 0:
		$waitTime.wait_time = initialWaitMax
	else:
		$waitTime.wait_time = randf_range(initialWaitMin, initialWaitMax)
	
	
	# connects proper signals
	anim.connect("animation_started", animStarted)
	anim.connect("animation_finished", animDone)


# if the unit is ready to summon and in the proper state, enter summon state
# otherwise, start the summon wait timer if it's not started
func _process(delta: float) -> void:
	if summonReady and unit.state == requiredState:
		unit.updateState("spawn")
	else:
		# start wait time if not waiting and not being summoned or summoning smth
		if not waiting and not (unit.state == "summon" or unit.state == "spawn"):
			$waitTime.start()
			waiting = true
	
	# delete itself if the unit is killed
	if unit.state == "dead":
		queue_free()


# if the animation that just played is the summon animation
# and the frame summon is negative
# create the summon object
func animDone(animName):
	if animName == "spawn":
		if frameSummon < 0:
			createSummon()
	# once the anim is finished, reset the wait tiemr
	$waitTime.start(randf_range(waitMin, waitMax))
	waiting = true
	unit.updateState("idle")


# func to run when an animation is started
func animStarted(animName):
	if animName == "spawn":
		if not frameSummon < 0:
			# start the delay timer so the summon spawns on the proper
			# frame of the anim
			$summonDelayTime.start(frameSummon)


# summons the specified object with specified event and variables
func createSummon():
	summonReady = false
	
	var level = get_tree().current_scene
	
	var objectInstance = summonObject.instantiate()
	
	objectInstance.global_position = unit.global_position
	
	objectInstance.global_position.x += (offsetX + randf_range(minX, maxX))
	objectInstance.global_position.y += (offsetY + randf_range(minY, maxY))
	
	if objectInstance.has_method(objectFunc):
		objectInstance.call_deferred(objectFunc)
	
	for i in variableModifications.keys():
		if i in objectInstance:
			objectInstance.set_deferred(i, variableModifications.get(i))
	
	level.add_child(objectInstance)


# when the summon delay stops, create the summoned unit
func _on_summon_delay_time_timeout() -> void:
	createSummon()


# when the wait timer stops, set summon to ready
# unit can summon as soon as they are in the correct state
func _on_wait_time_timeout() -> void:
	summonReady = true
	waiting = false
