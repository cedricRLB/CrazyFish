class_name Rank

var name: String = "blank"
var revenue_multiplicator : float = 1.0
var odd : float = 0.0

func _init(p_name: String, p_odd : float, p_revenue_multiplicator: float):
	name = p_name
	odd = p_odd
	revenue_multiplicator = p_revenue_multiplicator
