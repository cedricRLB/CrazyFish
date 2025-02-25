class_name Rarity

static var odd_sum: float = 0.0
static var odd_max_sum: float = 0.0
static var computed_odd_sum: float = 0.0
var odd: float = 0.0
var max_luck_odd: float = 0.0
var computed_odd: float = 0.0

var name: String = "blank"

var fishs = []

func _init(p_name: String, p_odd: float, p_max_luck_odd: float):
	name = p_name
	odd = p_odd
	odd_sum += p_odd
	
	max_luck_odd = p_max_luck_odd
	odd_max_sum += p_max_luck_odd

func set_computed_odd(p_odd: float):
	computed_odd = p_odd

func add_fish(obj_fish: Fish):
	fishs.push_back(obj_fish)

func get_total_fish_odds():
	if fishs.size() == 0:
		return 1
	var ret = 0.0
	for i in fishs:
		ret += i.odd
	return ret
