class_name Fish

static var odd_sum: float = 0.0
static var odd_max_sum: float = 0.0
static var computed_odd_sum: float = 0.0
var odd: float = 0.0
var max_luck_odd: float = 0.0
var computed_odd: float = 0.0

var name: String = "blank"
var revenue: float = 1.0
var texture: String = "blank"
var model: String = "blank"
var rarity: Rarity
var rank: Rank
var unique_trait: Trait

func _init(p_name: String, p_revenue: float, p_texture: String, p_model: String, p_rarity: Rarity, p_odd: float):
	name = p_name
	revenue = p_revenue
	texture = p_texture
	model = p_model
	rarity = p_rarity
	odd = p_odd
	rarity.add_fish(self)

func set_rank(p_rank: Rank):
	rank = p_rank
	revenue = float(revenue) * rank.revenue_multiplicator

func get_total_odd():
	return rarity.odd * odd * rank.odd

func get_index():
	rarity.fishs.find(self)
