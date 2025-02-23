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
		var fish: Fish = roll_fish()
		var rank: Rank = roll_rank()
		if return_dict.has(fish.name):
			if(return_dict[fish.name].has(rank.name)):
				return_dict[fish.name][rank.name] += 1
			else:
				return_dict[fish.name][rank.name] = 1
		else:
			return_dict[fish.name] = {}
			return_dict[fish.name][rank.name] = 1
	
	return return_dict


func roll() -> String:
	var fish = roll_fish()
	var rank = roll_rank()
	if fish == null || rank == null:
		print("error")
		return "error"
	return "you got a [color=blue]" + fish.rarity.name + " " + fish.name + "[/color] RANK [color=red]" + rank.name  + "[/color] | 1 in " + fish.get_total_odd()


func roll_fish() -> Fish:
	var roll_result = randf()
	var odd_count = 0.0
	var is_luck_consumed = false
	for i in ODDS_GEN.RARITIES:
		if roll_result <= i.odd + odd_count: # alors il s'agit de la raretée tirée
			# seconde couche de raretée, voir pour respin ou rescale
			var in_rarity_odd = 0.0
			for f in i.fishs:
				if roll_result <= f.odd + in_rarity_odd + odd_count: # alors il s'agit du poisson tiré
					return f
				in_rarity_odd += f.odd
		odd_count += i.odd
	print("bug de rng : " + str(roll_result))
	return null


func roll_rank():
	var roll_result = randf()
	var odd_count = 0.0
	for i in ODDS_GEN.RANKS:
		odd_count += i.odd
		if roll_result <= odd_count:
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
