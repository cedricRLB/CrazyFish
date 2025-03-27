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
		var fish: FishParam = roll_fish(rarity)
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
	var rolled_rarity : Rarity = roll_rarity()
	
	var rolled_fish: FishParam = roll_fish(rolled_rarity)
	var rolled_rank: Rank = roll_rank()
	var rolled_trait: Trait = roll_trait()
	
	var fish_item: FishItem = FishItem.new()
	fish_item.fish_param = rolled_fish
	fish_item.fish_rank = rolled_rank
	fish_item.fish_trait = rolled_trait
	
	ODDS_GEN.FISH_INVENTORY.add_fish(fish_item)
	
	if rolled_fish == null || rolled_rank == null || rolled_trait == null:
		print("error")
		return "error"
	return "you got a [color=blue]" + fish_item.fish_param.rarity.name + " " + fish_item.fish_param.name + "[/color] RANK [color=red]" + fish_item.fish_rank.name  + "[/color] [color=purple]" + fish_item.fish_trait.name + "[/color] | 1 in " + str(int(roundf(1/fish_item.get_total_odd())))


func roll_rarity() -> Rarity:
	var roll_result = randf()
	var odd_count = 0.0
	for i in ODDS_GEN.RARITIES:
		odd_count += i.computed_odd
		if roll_result <= odd_count:
			return i
	print("error rarity rng")
	return ODDS_GEN.RARITIES.front()

func roll_fish(p_rarity: Rarity) -> FishParam:
	return p_rarity.get_fishs().pick_random()

func roll_rank():
	var roll_result = randf()
	var odd_count = 0.0
	for r in ODDS_GEN.RANKS:
		odd_count += r.odd
		if roll_result <= odd_count: # alors il s'agit de la raretée tirée
			return r
	print("error rank rng")
	return ODDS_GEN.RANKS.front()

func roll_trait():
	var roll_result = randf()
	var odd_count = 0.0
	for t in ODDS_GEN.TRAITS:
		odd_count += t.odd
		if roll_result <= odd_count: # alors il s'agit de la raretée tirée
			return t
	print("error trait rng")
	return ODDS_GEN.TRAITS.front()
