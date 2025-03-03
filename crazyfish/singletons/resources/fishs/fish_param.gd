class_name FishParam
extends Resource

@export var name: String = ""
@export var description: String = ""
@export var revenue: float = 1.0
@export var texture: String

@export var world_enum_value: ODDS_GEN.WORLDS_NAMES
@export var rarity_enum_value: ODDS_GEN.RARITIES_NAMES

var world_of_origin: World
var rarity: Rarity

var rank: Rank
var unique_trait: Trait

func initialize():
	world_of_origin = ODDS_GEN.WORLDS[world_enum_value]
	rarity = ODDS_GEN.RARITIES[rarity_enum_value]
	rarity.add_fish(self)

func set_rank(p_rank: Rank):
	rank = p_rank
	revenue = float(revenue) * rank.revenue_multiplicator

func set_unique_trait(p_trait: Trait):
	unique_trait = p_trait
	revenue = float(revenue) * unique_trait.revenue_multiplicator

func get_total_odd():
	return rarity.odd * (float(1)/rarity.get_fishs().size()) * rank.odd
