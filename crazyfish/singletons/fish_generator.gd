extends Node

var fishs_params = {
}

var FISHS_BY_WORLD = {
	ODDS_GEN.LIGHTHOUSE: { # ID 100000+
		ODDS_GEN.COMMON:1
	},
	ODDS_GEN.ATLANTIS: { # ID 200000+
		
	},
	ODDS_GEN.NUCLEAR_SEA: { # ID 300000+
		
	}
}

func _init() -> void:
	generate_fish_params()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func generate_fish_params() -> void:
	for world in FISHS_BY_WORLD:
		for i in FISHS_BY_WORLD[world]:
			print(i)
