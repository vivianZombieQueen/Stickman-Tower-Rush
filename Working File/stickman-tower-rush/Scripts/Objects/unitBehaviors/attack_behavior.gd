extends Node2D


# time (in seconds) before attacking again
@export var TBA: float = 1
# access unit to set state
@export var unit: CharacterBody2D
# access a raycast to determine the range
@export var range: RayCast2D
# access animation player to determine if attacking
@export var anim: AnimationPlayer
# sets the custom state and animation for the unit to enter
@export var ability: String = "attack"


# determines if the unit can attack
var canAttack = true

# determines if the unit is in the attack animation
var attacking = false


func _ready() -> void:
	print_debug(get_path())
	anim.animation_finished.connect(attackFinished)


func _process(delta: float) -> void:
	
	# if unit is being summoned, ignore everything
	if unit.state != "summon":
		
		# is ray cast colliding with enemy
		if range.is_colliding() == true:
			
			# only attempt attack if enemy lane is same as own lane
			var enemy = range.get_collider()
			
			if enemy.lane == unit.lane:
				
				# unit MUST be either IDLE, WALKING, or using THIS attack to attempt another
				# unit must not be in attack animation
				if ((unit.state == "idle" or unit.state == "walk" or unit.state == ability) and not attacking):
					# if can attack, set state to attack and play animation
					if canAttack:
						unit.updateState(ability)
						# can no longer attack
						canAttack = false
						# currently playing animation
						attacking = true
					
					# if can't attack, go back to idle state
					else:
						unit.updateState("idle")
		
		
		# if not in the attack animation and in a valid state, continue walking
		elif attacking == false and (unit.state == "idle" or unit.state == ability):
			unit.updateState("walk")


## start tba timer after animation finishes
func attackFinished(animName):
	if animName == ability:
		
		# no longer attacking and is idle
		attacking = false
		unit.updateState("idle")
		
		## if unit has TBA, start TBA
		if TBA > 0:
			$tbaTime.start(TBA)
		
		## otherwise immediately allow attacking
		else:
			canAttack = true


## can attack after TBA is done
func _on_tba_time_timeout() -> void:
	canAttack = true
