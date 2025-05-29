extends Node

enum ITEM_TYPE {FISH, FISHING_RODS, BAITS, HOOKS}

const range_letters = ["", "K", "M", "B", "T"]

func _ready():
	pass

func convert_to_metric_string(int_score):
	var _range = 0
	return rec_number_range(int_score, _range)


func rec_number_range(int_score, p_range):
	int_score = int(int_score)
	var score = int_score / 1000
	var decimals = int_score % 1000
	decimals = decimals/100
	if(score >= 1):
		p_range+=1
		if((score / 1000) >= 1 ):
			return rec_number_range(score, p_range)
		else:
			return str(score) + "." + str(decimals) + range_letters[p_range]
	return str(int_score)
