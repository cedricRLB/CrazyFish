class_name FishParam
extends Resource

@export var name: String = ""
@export var description: String = ""
@export var price: float = 1.0
@export var texture: String

@export var world_enum_value: ODDS_GEN.WORLDS_NAMES
@export var rarity_enum_value: ODDS_GEN.RARITIES_NAMES

var _RID: String

var world_of_origin: World
var rarity: Rarity

var rank: Rank
var rank_enum_value: ODDS_GEN.RANKS_NAMES
var unique_trait: Trait
var trait_enum_value: ODDS_GEN.TRAITS_NAMES

var is_found: bool = false

func initialize(p_rid: String):
	self._RID = p_rid
	world_of_origin = ODDS_GEN.WORLDS[world_enum_value]
	rarity = ODDS_GEN.RARITIES[rarity_enum_value]
	rarity.add_fish(self)

func set_rarity(p_rarity: Rarity):
	rarity = p_rarity

func set_world_of_origin(p_world: World):
	world_of_origin = p_world

func set_rank(p_rank: Rank):
	rank = p_rank
	rank_enum_value = ODDS_GEN.RANKS.find(p_rank)
	compute_total_price()

func set_unique_trait(p_trait: Trait):
	unique_trait = p_trait
	trait_enum_value = ODDS_GEN.TRAITS.find(p_trait)
	compute_total_price()

func get_total_odd():
	return rarity.odd * (float(1)/rarity.get_fishs().size()) * rank.odd

func compute_total_price():
	if rank:
		price = float(price) * rank.revenue_multiplicator
	if unique_trait:
		price = float(price) * unique_trait.revenue_multiplicator
