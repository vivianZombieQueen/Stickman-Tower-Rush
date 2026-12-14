## handles functions that need to be called from anywhere
extends Node

## player's money count
var playerMoney = 0

## player's gem count
var playerGems = 0

## player's slot count
var slotCount = 5


## determines what level data should be gotten from
var currentLevel: String = ""


## units owned by the player
var ownedUnits = [
	"stickman",
	"beefy",
	"battery"
]


## stores card info
var card_info: Dictionary = {
	"stickman" : {
		"cost" : 10,
		"recharge" : 3,
		"unit" : preload("res://Scenes/Objects/Units/00_BasicStickman.tscn"),
		"image" : preload("res://Graphics/Sprites/UI/Cards/stickman.png")
	},
	
	"beefy" : {
		"cost" : 25,
		"recharge" : 10,
		"unit" : preload("res://Scenes/Objects/Units/01_Beefy.tscn"),
		"image" : preload("res://Graphics/Sprites/UI/Cards/beefy.png")
	},
	
	"battery" : {
		"cost" : 15,
		"recharge" : 25,
		"unit" : preload("res://Scenes/Objects/Units/02_Battery.tscn"),
		"image" : preload("res://Graphics/Sprites/UI/Cards/battery.png")
	}
}


## stores enemy info
var enemy_info: Dictionary = {
	"stickman" : {
		"object" : preload("res://Scenes/Objects/Enemies/00_EnemyBasic.tscn"),
	},
}


func _ready() -> void:
	var enemy = true
	var enemyMult = 1 if enemy else -1
	
	print(enemyMult)
