class_name Trait

static var odd_sum: float = 0.0
static var odd_max_sum: float = 0.0
static var computed_odd_sum: float = 0.0
var odd: float = 0.0
var max_luck_odd: float = 0.0
var computed_odd: float = 0.0

var name: String = "blank"
var revenue_multiplicator : float = 1.0
var path_particles: String = ""

func _init(p_name: String, p_odd: float, p_max_odd: float, p_revenue_multiplicator: float, p_path_particles: String):
	name = p_name
	odd = p_odd
	odd_sum += odd
	max_luck_odd = p_max_odd
	revenue_multiplicator = p_revenue_multiplicator
	path_particles = p_path_particles
