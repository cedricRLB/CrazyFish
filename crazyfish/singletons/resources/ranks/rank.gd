class_name Rank
extends Resource

static var odd_sum: float = 0.0
static var odd_max_sum: float = 0.0
static var computed_odd_sum: float = 0.0
var odd: float = 0.0
var max_luck_odd: float = 0.0
var computed_odd: float = 0.0

var name: String = "blank"
var revenue_multiplicator : float = 1.0
var size_multiplicator : float = 1.0

func _init(p_name: String, p_odd: float, p_max_odd: float, p_revenue_multiplicator: float, p_size_multiplicator: float):
	name = p_name
	odd = p_odd
	odd_sum += odd
	max_luck_odd = p_max_odd
	revenue_multiplicator = p_revenue_multiplicator
	size_multiplicator = p_size_multiplicator
