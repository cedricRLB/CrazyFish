class_name Rarity
extends Resource

static var odd_sum: float = 0.0
static var odd_max_sum: float = 0.0
static var computed_odd_sum: float = 0.0

@export var name: String = "blank"
@export var odd: float = 0.0
@export var max_luck_odd: float = 0.0


var computed_odd: float = 0.0

var fishs = []

func _init():
	pass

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
