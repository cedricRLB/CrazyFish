class_name Rarity
extends Resource

static var odd_sum: float = 0.0
static var odd_max_sum: float = 0.0
static var computed_odd_sum: float = 0.0

@export var name: String = "blank"
@export var odd: float = 0.0
@export var max_luck_odd: float = 0.0


var computed_odd: float = 0.0

var fishs_by_world = {}

func _init():
	pass

func set_computed_odd(p_odd: float):
	computed_odd = p_odd

func add_fish(obj_fish: FishParam):
	if fishs_by_world.has(obj_fish.world_of_origin):
		fishs_by_world[obj_fish.world_of_origin].push_back(obj_fish)
	else:
		fishs_by_world[obj_fish.world_of_origin] = [obj_fish]

func get_fishs():
	if fishs_by_world.has(ODDS_GEN.CURRENT_WORLD):
		return fishs_by_world[ODDS_GEN.CURRENT_WORLD]
	printerr(name + " rarity contains no definition for world " + ODDS_GEN.CURRENT_WORLD.name)
	return null
