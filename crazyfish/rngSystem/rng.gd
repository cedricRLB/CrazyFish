extends Node

var random

var luck_factor_rarity = 1
var luck_factor_rank = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	random = RandomNumberGenerator.new()
	random.randomize()

func rollMultiple() -> Dictionary:
	var return_dict = {}
	for i in 1000:
		var fish = rollFish()
		var rank_id = rollRank()
		if fish[0] == 500:
			continue
		if return_dict.has(fish[2]):
			if(return_dict[fish[2]].has(str(rank_id+1))):
				return_dict[fish[2]][str(rank_id+1)] += 1
			else:
				return_dict[fish[2]][str(rank_id+1)] = 1
		else:
			return_dict[fish[2]] = {}
			return_dict[fish[2]][str(rank_id+1)] = 1
	
	return return_dict

func roll() -> String:
	var fish = rollFish()
	var rank_id = rollRank()
	if fish[0] == 500:
		return "error"
	var total_spin_odd = 1 / ( fish[0] * ODDG.SUB_RARITY_ODDS[rank_id] )
	return "you got a [color=blue]" + fish[2] + " " + fish[3] + "[/color] RANK [color=red]" + str(rank_id+1)  + "[/color] | 1 in " + str(total_spin_odd)

func rollFish() -> Array:
	var result = randf()
	var i_total = 0
	var is_luck_consumed = false
	for i in ODDG.odds_array.size():
		var val_fish = ODDG.odds_array[i]
		i_total += val_fish[0]
		if result <= i_total:
			if luck_factor_rarity != 1 && !is_luck_consumed:
				var odd_rescale_rarity = getOddForRescaleRarity(val_fish[1])
				if randf() <= odd_rescale_rarity: #second tirage pour savoir si la luck lui accorde les raretés suppérieures
					var ratio_result_rarity = result - getTotalOddsToRarity(val_fish[1]+1)
					var total_odds_actual_rarity = ODDG.RARITY_ODDS[val_fish[1]]
					var rest_odds = 1-total_odds_actual_rarity
					result += ratio_result_rarity / total_odds_actual_rarity * rest_odds
				else:
					return val_fish
				is_luck_consumed = true
			else:
				return val_fish
	print("bug de rng : " + str(result))
	return [500]

func rollRank():
	var result = randf()
	#TODO luck
	var i_total = 0
	for i in ODDG.SUB_RARITY_ODDS.size():
		i_total += ODDG.SUB_RARITY_ODDS[i]
		if result <= i_total:
			return i

func getOddForRescaleRarity(rarity : int):
	return (luck_factor_rarity-1) * (1-(rarity/ODDG.RARITY_ODDS.size()))

func getTotalOddsToRarity(rarity : int):
	if rarity < 0:
		return 0
	var total_ret = 0.0
	for i in range(0,rarity):
		total_ret += ODDG.RARITY_ODDS[i]
	return total_ret
