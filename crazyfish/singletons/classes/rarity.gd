class_name Rarity

static var odd_sum: float = 0.0
var name: String = "blank"
var odd: float = 0.0

var fishs = []

func _init(p_name: String, p_odd: float):
	name = p_name
	odd = p_odd
	odd_sum += p_odd

func add_fish(obj_fish: Fish):
	fishs.push_back(obj_fish)

func get_total_fish_odds():
	if fishs.size() == 0:
		return 1
	var ret = 0.0
	for i in fishs:
		ret += i.odd
