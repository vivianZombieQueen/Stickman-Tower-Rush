extends Node

var energyCount = 0

var enemyCount = 0

var unitCount = 0

var energyHolderPos: Vector2 = Vector2(0, 0)

signal energyUpdate

func giveEnergy(count: int = 0):
	energyCount += count
	energyUpdate.emit()
