extends Node

var odds_array = []

var SAVE_PATH = "res://odds.txt"

const RARITY_ODDS = [0.58, 0.21, 0.109, 0.06, 0.028, 0.012, 0.001]
const RARITY_NAMES = ["COMMON", "UNCOMMON", "RARE", "EPIC", "LEGENDARY", "INSANE", "CRAZY MAD"]
const FISH_BY_RARITY = [
	["GOLDFISH", "FISH", "LONGFOOT"],
	["SALOMON", "STICKFISH", "WHEELFISH"],
	["SWORDFISH", "CLOWNFISH", "SHARP_SHARK"],
	["NIGGAFISH", "SAWFISH", "BIRDFISH"],
	["SKATEFISH"],
	["BIKEFISH"],
	["FATASSFISH"]
]

const SUB_RARITY_ODDS = [0.6, 0.25, 0.1, 0.049, 0.001]
const EARNING_FACTOR_BY_SUB_RARITY = [1, 1.2, 1.5, 2, 5, 10]

func _ready() -> void:
	var total_odds = 0
	var odd = 0
	for i in RARITY_ODDS.size():
		odd = RARITY_ODDS[i]
		for y in FISH_BY_RARITY[i].size():
			var odd_y = odd / FISH_BY_RARITY[i].size()
			var fish_name = FISH_BY_RARITY[i][y]
			odds_array.push_back([odd_y, i, RARITY_NAMES[i], fish_name])
			total_odds += odd_y
			#for z in SUB_RARITY_ODDS.size():
			#	var odd_z = odd_y * SUB_RARITY_ODDS[z]
			#	odds_array.push_back([odd_z, i, fish_name, "TIER "+str(z+1)])
			#	total_odds += odd_z
	if total_odds != 1:
		print("total odds does not sum up to 1 but " + str(total_odds))
	save()


func save():
	var data_file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	data_file.store_string(str(odds_array))
	data_file.close()
