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
	return "you got a [color=blue]" + fish.rarity.name + " " + fish.name + "[/color] RANK [color=red]" + rank.name  + "[/color] | 1 in " + str(roundf(1/fish.get_total_odd()))


func roll_rarity() -> Rarity:
	var roll_result = randf()
	var odd_count = 0.0
	var rarity_index = 0
	var next_rarity_granted = false
	for i in ODDS_GEN.RARITIES:
		# si luck accordée on donne le prochain rang
		if next_rarity_granted:
			return i
		odd_count += i.odd
		rarity_index += 1
		if roll_result <= odd_count: # alors il s'agit de la raretée tirée
			next_rarity_granted = roll_next_rarity(rarity_index) # roll pour savoir si le joueur a remporté la raretée suivante
			if !next_rarity_granted:
				return i
	print("error rarity rng")
	return null

func roll_fish(p_rarity: Rarity) -> Fish:
	var roll_result = randf()
	var odd_count = 0.0
	var fish_index = 0
	var next_rarity_granted = false
	for f in p_rarity.fishs:
		odd_count += f.odd
		fish_index += 1
		if roll_result <= odd_count : # alors il s'agit de la raretée tirée
			return f
	print("error fish rng")
	return null

func roll_rank():
	var roll_result = randf()
	var odd_count = 0.0
	var rank_index = 0
	for r in ODDS_GEN.RANKS:
		odd_count += r.odd
		rank_index += 1
		if roll_result <= odd_count: # alors il s'agit de la raretée tirée
			return r
	print("error fish rng")
	return null

func roll_next_rarity(p_rarity_index: int):
	var ret_val = 0.0
	var luck_basic_odd = luck_rarity
	if luck_basic_odd == 0 || p_rarity_index == ODDS_GEN.RARITIES.size():
		return false
	var luck_for_rarity = luck_basic_odd/(p_rarity_index+1/ODDS_GEN.RARITIES.size()+1)
	if randf() <= luck_for_rarity:
		return true
	return false
