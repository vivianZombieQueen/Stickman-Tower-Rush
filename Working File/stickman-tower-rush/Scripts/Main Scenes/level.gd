extends Node2D

## current state of level intro
var introState = "done"

## the unit slot scene
var newSlot = preload("res://Scenes/UI/unit_slot.tscn")

## the preview enemy scene
var enemyPreview = preload("res://Scenes/Objects/Enemies/preview_enemy.tscn")

## stores all the units that will be chosen for the level
var lineUp = []


## how much points the game can spend to spawn enemies
var totalSpendingPoints = 0

## how much time until the first wave spawns
var prepTime = 3

## maximum time before next wave spawns
var maxTime = 6

## minimum time before next wave can spawn
var minTime = 1

## how much points the game gets per wave
var pointIncrement = 1

## total number of waves per level
var totalWaves = 5

## the current wave number
var currentWave = 0

## enemies that can spawn in level
var enemiesInLevel = []

## points of enemies in level
var enemyPoints = []


## run when loaded
func _ready() -> void:
	# hide player hud
	$playerViewport/playerHUD.hide()
	
	# create enemy preview
	buildPreview()
	
	# start into
	levelIntro()


## spawns the enemy previews
func buildPreview():
	if LevelData.levelData.has(GlobalLoad.currentLevel):
		# repeat for each dictionary in preview
		var previewList = LevelData.levelData[GlobalLoad.currentLevel]["preview"]
		var uniqueEnemies = previewList.size()
		
		for i in uniqueEnemies:
			var previewType = previewList[i]["type"]
			var previewCount = previewList[i]["count"]
			
			for p in previewCount:
				var newPreview = enemyPreview.instantiate()
				add_child(newPreview)
				newPreview.loadInfo(previewType)
				newPreview.randomPlacement()
				newPreview.layer()
	
	
	## if the level doesn't exist boot back to level select
	else:
		print("Level not found")
		get_tree().change_scene_to_file("res://Scenes/Main Scenes/world_map.tscn")


## play the level intro
## set intro state to start
func levelIntro():
	introState = "start"
	$"Camera Move Animation".play("Level Intro Start")


## spawns the specified enemy
func spawnEnemy(enemyType: String):
	var summon = GlobalLoad.enemy_info[enemyType]["object"].instantiate()
	summon.summon(0)
	add_child(summon)


## starts unit selector process
func chooseUnits():
	print("choose bruh")


## automatically assigns the first units equal to player's slot count
func autoAssignUnits():
	for i in GlobalLoad.slotCount:
		# if the i would go off the owned units list, then stop
		if i > GlobalLoad.ownedUnits.size() - 1:
			break
		
		# adds a new slot and sets it's data
		var addSlot = newSlot.instantiate()
		addSlot.loadCardData(GlobalLoad.ownedUnits[i])
		addSlot.playerHUD = $playerViewport/playerHUD
		
		# puts the new slot in the line up
		lineUp.append(addSlot)
	
	introState = "end"
	$"Camera Move Animation".play("Level Intro End")


## actually puts the cards into your HUD
func buildLineUp():
	for i in lineUp.size():
		$playerViewport/playerHUD/slotContainerHorizontal.add_child(lineUp[i])


## check to see if player can choose units
## if they can't proceed with the intro
func _on_intro_pause_timer_timeout() -> void:
	if GlobalLoad.ownedUnits.size() > GlobalLoad.slotCount:
		chooseUnits()
	else:
		autoAssignUnits()


## run when finished with animation
func _on_camera_move_animation_animation_finished(anim_name: StringName) -> void:
	# if in start state, start the pause timer
	if introState == "start":
		
		$"Intro Pause Timer".start(3)
	
	# if in end state, build the line up and show the hud
	if introState == "end":
		buildLineUp()
		$playerViewport/playerHUD.show()
		$playerViewport/playerHUD.gameStart()
		
		beginLevel()


## starts the wave countdown
func beginLevel():
	totalSpendingPoints = LevelData.levelData[GlobalLoad.currentLevel]["startingPoints"]
	prepTime = LevelData.levelData[GlobalLoad.currentLevel]["prepTime"]
	maxTime = LevelData.levelData[GlobalLoad.currentLevel]["maxTime"]
	minTime = LevelData.levelData[GlobalLoad.currentLevel]["minTime"]
	pointIncrement = LevelData.levelData[GlobalLoad.currentLevel]["pointIncrement"]
	totalWaves = LevelData.levelData[GlobalLoad.currentLevel]["waveCount"]
	
	## adds the enemies into the level as well as their points
	var enemyData = LevelData.levelData[GlobalLoad.currentLevel]["enemies"]
	var enemyCount = enemyData.size()
	
	for i in enemyCount:
		for w in enemyData[i]["weight"]:
			enemiesInLevel.append(enemyData[i]["type"])
			enemyPoints.append(enemyData[i]["points"])
	
	print(enemiesInLevel)
	print(enemyPoints)
	
	$"Wave Countdown".start(prepTime)


## when the time for the next wave is reached
func _on_wave_countdown_timeout() -> void:
	# increase current wave by 1
	currentWave += 1
	
	print(currentWave)
	
	summonEnemies()
	
	# give player maximum time until next wave spawns assuming there are more waves
	# also give game more spending points
	if currentWave < totalWaves:
		$"Wave Countdown".start(maxTime)
		totalSpendingPoints += pointIncrement


## spawns enemies for the current wave
func summonEnemies():
	var wavePoints = totalSpendingPoints
	
	# values from these lists will be removed if they can not be spawned
	var enemiesValidThisWave = enemiesInLevel
	var enemiesValidThisWavePoints = enemyPoints
	
	for i in wavePoints:
		# remove enemies too expensive
		for p in enemiesValidThisWavePoints.size():
			if enemiesValidThisWavePoints[p] > wavePoints:
				enemiesValidThisWave.remove_at(p)
				enemiesValidThisWavePoints.remove_at(p)
		
		# if there are no enemies valid to spawn, break the loop
		if enemiesValidThisWave.size() < 1:
			print("out of valid enemies")
			break
		
		# choose a random valid enemy, spawn them and remove points
		var randomNum = randi_range(0, enemiesValidThisWave.size() - 1)
		spawnEnemy(enemiesValidThisWave[randomNum])
		wavePoints -= enemiesValidThisWavePoints[randomNum]
