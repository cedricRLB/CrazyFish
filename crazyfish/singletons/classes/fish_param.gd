class_name FishParam

var id: int
var name: String = ""
var description: String = ""
var revenue: float = 1.0
var texture: String

var world_of_origin: World
var rarity: Rarity
var rank: Rank
var unique_trait: Trait

func _init():
	pass

func set_rank(p_rank: Rank):
	rank = p_rank
	revenue = float(revenue) * rank.revenue_multiplicator

func set_unique_trait(p_trait: Trait):
	unique_trait = p_trait
	revenue = float(revenue) * unique_trait.revenue_multiplicator

func get_total_odd():
	return rarity.odd * (1/rarity.fishs.size()) * rank.odd
