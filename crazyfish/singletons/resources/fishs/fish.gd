class_name Fish
extends Resource

static var odd_sum: float = 0.0
@export var odd: float = 0.0
@export var name: String = "blank"
@export var revenue: float = 1.0
@export var texture: String = "blank"
var world_of_origin: World
var rarity: Rarity
var rank: Rank
var unique_trait: Trait

func _init(p_name: String, p_revenue: float, p_texture: String, p_rarity: Rarity, p_odd: float):
	name = p_name
	revenue = p_revenue
	texture = p_texture
	rarity = p_rarity
	odd = p_odd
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
