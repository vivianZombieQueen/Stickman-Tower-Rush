extends Control

## starting energy
var playerEnergy = 50


## run when loaded
func _ready() -> void:
	BattleData.energyUpdate.connect(_on_energy_update)
	# set the energy counter text
	BattleData.energyCount = playerEnergy
	updateEnergyCounter()
	
	BattleData.energyHolderPos = $energyImage.global_position + $energyImage.pivot_offset


## updates energy counter text to display player's energy
func updateEnergyCounter():
	$energyCountText.text = str(BattleData.energyCount)


## modifies energy by determined amount and updates the counter
func modifyEnergy(value: int):
	BattleData.giveEnergy(value)


## when timer runs out gain 1 energy and update energy counter
func _on_energy_gain_timer_timeout() -> void:
	modifyEnergy(1)


## starts the energy timer
func gameStart():
	$energyGainTimer.start()


func _on_energy_update() -> void:
	updateEnergyCounter()
