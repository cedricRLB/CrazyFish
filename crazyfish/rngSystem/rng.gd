extends Node

var random

var luck_rarity = 0.0
var luck_fish = 0.0
var luck_rank = 0.0

func _ready() -> void:
	random = RandomNumberGenerator.new()
	random.randomize()


func roll_multiple() -> Dictionary:
	var return_dict = {}
	for i in 1000:
		var rarity : Rarity = roll_rarity()
		var fish: Fish = roll_fish(rarity)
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
	var rarity : Rarity = roll_rarity()
	var fish: Fish = roll_fish(rarity)
	var rank: Rank = roll_rank()
	fish.set_rank(rank)
	if fish == null || rank == null:
		print("error")
		return "error"
	ODDS_GEN.INVENTORY.add_fish(fish)
	return "you got a [color=blue]" + fish.rarity.name + " " + fish.name + "[/color] RANK [color=red]" + rank.name  + "[/color] | 1 in " + str(roundf(1/fish.get_total_odd()))


func roll_rarity() -> Rarity:
	var roll_result = randf()
	var odd_count = 0.0
	for i in ODDS_GEN.RARITIES:
		odd_count += i.computed_odd
		if roll_result <= odd_count:
			return i
	print("error rarity rng")
	return ODDS_GEN.RARITIES.front()

func roll_fish(p_rarity: Rarity) -> Fish:
	var roll_result = randf()
	var odd_count = 0.0
	for f in p_rarity.fishs:
		odd_count += f.odd
		if roll_result <= odd_count : # alors il s'agit de la raretée tirée
			return f
	print("error fish rng")
	return p_rarity.fishs.front()

func roll_rank():
	var roll_result = randf()
	var odd_count = 0.0
	for r in ODDS_GEN.RANKS:
		odd_count += r.odd
		if roll_result <= odd_count: # alors il s'agit de la raretée tirée
			return r
	print("error rank rng")
	return ODDS_GEN.RANKS.front()
