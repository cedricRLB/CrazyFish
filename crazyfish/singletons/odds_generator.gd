extends Node

var odds_array = []

var SAVE_PATH = "res://odds.txt"

const RARITY_ODDS = [0.58, 0.21, 0.109, 0.06, 0.028, 0.012, 0.001]

const FISH_BY_RARITY = [
	["GOLDFISH", "FISH", "LONGFOOT"],
	["SALOMON", "STICKFISH", "WHEELFISH"],
	["SWORDFISH", "CLOWNFISH", "SHARP_SHARK"],
	["NIGGAFISH", "SAWFISH", "BIRDFISH"],
	["SKATEFISH"],
	["BIKEFISH"],
	["FATASSFISH"]
]

#const SUB_RARITY_ODDS = [0.8889, 0.1, 0.01, 0.001, 0.0001]

#const EARNINGS_ODDS = [0.58, 0.21, 0.109, 0.06, 0.028, 0.012, 0.001]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var total_odd = 0
	var odd = 0
	for i in RARITY_ODDS.size():
		odd = RARITY_ODDS[i]
		for y in FISH_BY_RARITY[i].size():
			var odd_y = odd / FISH_BY_RARITY[i].size()
			var fish_name = FISH_BY_RARITY[i][y]
			odds_array.push_back([odd_y, i, fish_name])
			total_odd += odd_y
			#for z in SUB_RARITY_ODDS.size():
			#	var odd_z = odd_y * SUB_RARITY_ODDS[z]
			#	odds_array.push_back([odd_z, i, fish_name, "TIER "+str(z+1)])
			#	total_odd += odd_z
	odds_array.push_back(total_odd)
	save()


func save():
	var data_file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	data_file.store_string(str(odds_array))
	data_file.close()
