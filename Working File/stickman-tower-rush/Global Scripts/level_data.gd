extends Node

var levelData: Dictionary = {
	# name of level
	"testLevel" : {
		## pre level info
		
		# determines what enemies should appear in preview
		"preview" : [
			{
				# which enemy should appear
				"type" : "stickman",
				# how much of said enemy
				"count" : 3
			},
			{
				"type" : "stickman",
				"count" : 3
			},
		],
		
		
		# determines the enemies in the level, their weight, and their points
		"enemies" : [
			{
				# which enemy can spawn
				"type" : "stickman",
				# how likely will it spawn (how much it appears in the enemy list
				"weight" : 1,
				# how much points will it take from the wave
				"points" : 1,
			}
		],
		
		
		# name of level to show
		"displayName" : "Test Level",
		
		
		## basic level info
		
		# how much seconds until enemies spawn
		"prepTime" : 3,
		
		# how much % hp must be depleted to progress
		# must be 0.0 - 1.0
		"hpProgress" : 1.0,
		
		# how quickly next wave can trigger in seconds
		"minTime" : 2,
		
		# how long until next wave is auto triggered in seconds
		"maxTime" : 6,
		
		# determines how much points the game gets per wave
		"pointIncrement" : 2.0,
		
		# how much points the game has on wave 1
		"startingPoints" : 1.0,
		
		# determines number of waves
		"waveCount" : 3,
		
		
		# hand made wave
		"wave2" : {
			# enemies in wave
			"enemies" : [
				{
					# enemy to appear
					"type" : "stickman",
					# how much of the enemy
					"count" : 2,
					# what lanes to appear in
					"lane" : 2,
					# how much points to remove from the wave
					"points" : 2
				}
			],
			# if the auto wave should be overridden
			"override" : false,
		}
	}
	
	
	
}
