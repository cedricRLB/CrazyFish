extends Node

class_name FishItem

var fish_RID: String
var fish_trait: Trait
var fish_rank: Rank
var fish_mm_size: int

var rank_enum_value: ODDS_GEN.RANKS_NAMES
var trait_enum_value: ODDS_GEN.TRAITS_NAMES

var fish_param: FishParam

var total_odd: float = 0

func _init() -> void:
	fetch_fish_info()

func fetch_fish_info() -> void:
	if fish_param:
		fish_RID = fish_param._RID
	if fish_RID && ! fish_param:
		fish_param = FISHS_GEN.fish_resources.get(fish_RID)
	if rank_enum_value && !fish_rank:
		fish_rank = ODDS_GEN.RANKS[rank_enum_value]
	if trait_enum_value && !fish_trait:
		fish_trait = ODDS_GEN.TRAITS[trait_enum_value]
	if is_complete():
		total_odd = get_total_odd()

func is_complete() -> bool:
	if fish_RID != "" && str(rank_enum_value) != "" && str(trait_enum_value) != "":
		return true
	return false

func get_total_odd() -> float:
	return fish_param.rarity.odd * (float(1)/fish_param.rarity.get_fishs().size()) * fish_rank.odd * fish_trait.odd

func get_as_dict() -> Dictionary:
	var serialized_object: Dictionary = inst_to_dict(self)
	return serialized_object
