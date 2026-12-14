extends TextureButton


## determines the cost of the unit
@export var cost: int = 10

## recharge time in seconds
@export var rechargeTime = 3.0

## the parent HUD scene
@export var playerHUD: Control

## the unit the card should summon
@export var unitSummon: PackedScene


## determines if unit is recharged
var recharged: bool = true

## how charged the unit currently is
var currentCharge = rechargeTime

## how long the recharge update timer should run
## also how much the current charge should increase by
var chargeValue = 0.05


## run when loaded
func _ready() -> void:
	# set the cost text
	updateCostText()


## runs every frame
func _process(delta: float) -> void:
	# updates recharge bar
	updateChargeBar()
	updateSlotColoring()


## fills recharge bar or hides it
func updateChargeBar():
	if recharged:
		$chargeBar.hide()
	else:
		$chargeBar.show()
		$chargeBar.value = currentCharge / rechargeTime


func updateSlotColoring():
	if recharged and playerHUD.playerEnergy >= cost:
		self_modulate = Color(1, 1, 1, 1)
	else:
		self_modulate = Color(0.2, 0.2, 0.2, 1)


## updates the unit cost text to display the unit's cost
func updateCostText():
	$unitCostText.text = str(cost)


## sets unit to not be recharged and starts the recharge timer
func startRecharge():
	recharged = false
	currentCharge = 0
	$rechargeTimer.start(chargeValue)


## when clicked, check for energy and recharge. 
## if player has enough energy, summon unit and start recharge
func _on_pressed() -> void:
	# check energy and recharge
	if BattleData.energyCount >= cost and recharged:
		# remove energy and update counter
		playerHUD.modifyEnergy(-cost)
		
		# start recharge
		startRecharge()
		
		# summon unit in summon state
		spawnUnit()


## increases the charge time by 0.05
## if current charge hasn't reached the recharge time, reset timer
## otherwise set unit to be recharged
func _on_recharge_timer_timeout() -> void:
	currentCharge += chargeValue
	
	
	if currentCharge >= rechargeTime:
		recharged = true
		currentCharge = rechargeTime
	else:
		$rechargeTimer.start(chargeValue)


## spawns the set unit in the current level in the summon state
func spawnUnit():
	var level = get_tree().current_scene
	
	var unitInstance = unitSummon.instantiate()
	unitInstance.summon()
	
	level.add_child(unitInstance)


## replace default exports with card info dict
func loadCardData(type: String):
	if GlobalLoad.card_info.has(type):
		cost = GlobalLoad.card_info[type]["cost"]
		rechargeTime = GlobalLoad.card_info[type]["recharge"]
		unitSummon = GlobalLoad.card_info[type]["unit"]
		texture_normal = GlobalLoad.card_info[type]["image"]
		
		updateCostText()
	
