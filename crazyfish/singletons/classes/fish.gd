class_name Fish

var name: String = "blank"
var revenue: float = 1
var texture: String = "blank"
var model: String = "blank"
var odd: float = 0.0
var rarity: Rarity
var rank: Rank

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
