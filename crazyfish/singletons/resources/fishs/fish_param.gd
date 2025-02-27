class_name Fish
extends Resource

@export var world_index: ODDS_GEN.WORLDS_NAMES = ODDS_GEN.WORLDS_NAMES.LIGHTHOUSE
@export var rarity_index: ODDS_GEN.RARITIES_NAMES = ODDS_GEN.RARITIES_NAMES.COMMON
@export var odd: float = 0.0
@export var name: String = "blank"
@export var revenue: float = 1.0
@export var texture: Texture2D

var world_of_origin: World

var rarity: Rarity
var rank: Rank
var unique_trait: Trait

func _init():
	rarity = ODDS_GEN.RARITIES[rarity_index]
	world_of_origin = ODDS_GEN.WORLDS[world_index]
	rarity.add_fish(self)

func set_rank(p_rank: Rank):
	rank = p_rank
	revenue = float(revenue) * rank.revenue_multiplicator

func set_unique_trait(p_trait: Trait):
	unique_trait = p_trait
	revenue = float(revenue) * unique_trait.revenue_multiplicator

func get_total_odd():
	return rarity.odd * odd * rank.odd

func get_index():
	rarity.fishs.find(self)
