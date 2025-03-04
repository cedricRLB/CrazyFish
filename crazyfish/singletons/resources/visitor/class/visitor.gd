extends Resource
class_name Visitor

static var is_daniel_deployed: bool = false

var computed_odd: float = 0.0

@export var name: String = ""
@export var revenue_multiplicator : float = 1.0

@export var odd: float = 0.0
@export var max_luck_odd: float = 0.0

var focused_fish: FishParam
var focused_fish_amount: int
var given_unit_price: int
var given_total_price: int

func initialise():
	if name == "":
		name = NameGenerator.get_random_name()
