extends Node

var random

var luck_factor_rarity = 1
var luck_factor_rank = 1


func _ready() -> void:
	random = RandomNumberGenerator.new()
	random.randomize()


func roll_multiple() -> Dictionary:
	var return_dict = {}
	for i in 1000:
		var fish = roll_fish()
		var rank_id = roll_rank()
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
	var fish = roll_fish()
	var rank_id = roll_rank()
	if fish[0] == 500:
		return "error"
	var total_spin_odd = 1 / ( fish[0] * ODDS_GEN.SUB_RARITY_ODDS[rank_id] )
	return "you got a [color=blue]" + fish[2] + " " + fish[3] + "[/color] RANK [color=red]" + str(rank_id+1)  + "[/color] | 1 in " + str(total_spin_odd)


func roll_fish() -> Array:
	var roll_result = randf()
	var i_total = 0
	var is_luck_consumed = false
	for i in ODDS_GEN.odds_array.size():
		var val_fish = ODDS_GEN.odds_array[i]
		i_total += val_fish[0]
		if roll_result <= i_total:
			if luck_factor_rarity != 1 && !is_luck_consumed:
				var odd_rescale_rarity = get_odd_for_rescale_rarity(val_fish[1])
				if randf() <= odd_rescale_rarity: #second tirage pour savoir si la luck lui accorde les raretés suppérieures
					var ratio_result_rarity = roll_result - get_total_odds_to_rarity(val_fish[1]+1)
					var total_odds_actual_rarity = ODDS_GEN.RARITY_ODDS[val_fish[1]]
					var rest_odds = 1-total_odds_actual_rarity
					roll_result += ratio_result_rarity / total_odds_actual_rarity * rest_odds
				else:
					return val_fish
				is_luck_consumed = true
			else:
				return val_fish
	print("bug de rng : " + str(roll_result))
	return [500]


func roll_rank():
	var roll_result = randf()
	#TODO luck
	var i_total = 0
	for i in ODDS_GEN.SUB_RARITY_ODDS.size():
		i_total += ODDS_GEN.SUB_RARITY_ODDS[i]
		if roll_result <= i_total:
			return i


func get_odd_for_rescale_rarity(rarity : int):
	return (luck_factor_rarity-1) * (1-(rarity/ODDS_GEN.RARITY_ODDS.size()))


# ?? TODO: rename
func get_total_odds_to_rarity(rarity : int):
	if rarity < 0:
		return 0
	var total_ret = 0.0
	for i in range(0,rarity):
		total_ret += ODDS_GEN.RARITY_ODDS[i]
	return total_ret
