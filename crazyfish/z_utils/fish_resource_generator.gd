@tool
extends EditorScript

const FISH_NAMES = [
	["Cod", "Tuna", "Carp", "Bass", "Catfish"],
	["Seahorse", "Ray", "Betta", "Goby", "Jellyfish"],
	["Shark", "Piranha", "Barracuda", "Viperfish", "Lamprey"]
]

const EXCLUSIVE_FISH_NAMES = [ #### ONLY CRAZY_FISH RARITY
	["Mermaid"],
	["Alien"],
	["Kraken"]
]

const PREFIXES = [ ### 11 prefix total; 3 COMMON, 2 UNCOMMON, 2 RARE, 2 EPIC, 1 LEGENDARY, 1 INSANE
	["Hammer", ],
	["Trumpet", "Harp", "Trident", "Helmet", "Sword", "Potery", "Scroll", "S"],
	["Army", "Secret agent", "X-Ray"]
]

func _run():
	create_many_fish()

func create_many_fish():
	var worlds = ODDS_GEN.WORLDS
	for i in worlds:
		var fish = FishParam.new()
		fish.id = "fish_%d" % i
		
		# Générer un nom aléatoire à partir des composants
		var prefix = PREFIXES[randi() % PREFIXES.size()]
		var base_name = FISH_NAMES[randi() % FISH_NAMES.size()]
		fish.name = "%s %s" % [prefix, base_name]
		
		fish.world_of_origin = i
		
		# Assigner une rareté selon une certaine distribution
		var rarity_roll = randf()
		if rarity_roll < 0.5:
			fish.rarity = ODDS_GEN.COMMON
		elif rarity_roll < 0.8:
			fish.rarity = ODDS_GEN.UNCOMMON
		elif rarity_roll < 0.95:
			fish.rarity = ODDS_GEN.RARE
		elif rarity_roll < 0.99:
			fish.rarity = ODDS_GEN.EPIC
		else:
			fish.rarity = ODDS_GEN.LEGENDARY
		
		fish.description = "Un %s fascinant originaire de %s" % [base_name.to_lower(), i.name]
		fish.size_range = Vector2(0.5 + randf() * 0.5, 1.0 + randf() * 4.0)
		fish.value = int(10 * (fish.rarity + 1) * (1.0 + randf()))
		
		# Sauvegarder la ressource
		var path = "res://data/fish/fish_%d.tres" % i
		ResourceSaver.save(fish, path)
