extends Node

var random
var total_ODDS = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in ODDS:
		total_ODDS += i
	if total_ODDS != 1:
		push_error("total odds in rng const ODDS does not sum up to 1, got " + str(total_ODDS))
	random = RandomNumberGenerator.new()
	random.randomize()

func roll():
	var result = randf()
	var i_total = 0
	var it = 0
	for i in ODDS:
		i_total += i
		if result < i_total:
			return it
		else:
			it+=1
