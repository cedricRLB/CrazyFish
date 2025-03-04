class_name Lucks

const SAVE_PATH = "user://CrazyFishLuckData.save"

const luck_rarity_level_max: int = 50
const luck_rank_level_max: int = 50
const luck_trait_level_max: int = 50

static var luck_rarity_level: int = 0
static var luck_rank_level: int = 0
static var luck_trait_level: int = 0

static var luck_rarity_level_temp: int = 0
static var luck_rank_level_temp: int = 0
static var luck_trait_level_temp: int = 0

static func _init() -> void:
	read()
	compute_actual_rarities_odds()
	compute_actual_ranks_odds()
	compute_actual_traits_odds()

static func increment_luck(property: StringName) -> bool:
	match property:
		"rarity":
			luck_rarity_level += 1
			compute_actual_rarities_odds()
		"rank":
			luck_rank_level += 1
			compute_actual_ranks_odds()
		"trait":
			luck_trait_level += 1
			compute_actual_traits_odds()
		_:
			print("invalid property " + property + " on function luck_values::increment_luck()")
			return false
	save()
	return true

static func compute_luck_for_rarity(p_rarity : Rarity):
	var alpha = (float(luck_rarity_level) + float(luck_rarity_level_temp)) / float(luck_rarity_level_max )
	var value = p_rarity.odd * (1 - alpha) + p_rarity.max_luck_odd * alpha
	return value

static func compute_luck_for_rank(p_rank : Rank):
	var alpha = (float(luck_rank_level) + float(luck_rank_level_temp)) / float(luck_rank_level_max )
	var value = p_rank.odd * (1 - alpha) + p_rank.max_luck_odd * alpha
	return value

static func compute_luck_for_trait(p_trait : Trait):
	var alpha = (float(luck_trait_level) + float(luck_trait_level_temp)) / float(luck_trait_level_max )
	var value = p_trait.odd * (1 - alpha) + p_trait.max_luck_odd * alpha
	return value

static func compute_actual_rarities_odds():
	print("RARITIES ODDS FOR CURRENT LUCK LEVEL :")
	var total = 0.0
	for r in ODDS_GEN.RARITIES:
		var computed_odd = compute_luck_for_rarity(r)
		r.computed_odd = computed_odd
		print(r.name + " odd: " + str(computed_odd))
		total += computed_odd
	print("TOTAL ODDS : " + str(total))
	if str(total) != "1.0":
		push_error("total computed odds does not sum up to 1 but " + str(total))

static func compute_actual_ranks_odds():
	print("RANK ODDS FOR CURRENT LUCK LEVEL :")
	var total = 0.0
	for r in ODDS_GEN.RANKS:
		var computed_odd = compute_luck_for_rank(r)
		r.computed_odd = computed_odd
		print(r.name + " odd: " + str(computed_odd))
		total += computed_odd
	print("TOTAL ODDS : " + str(total))
	if str(total) != "1.0":
		push_error("total computed odds does not sum up to 1 but " + str(total))

static func compute_actual_traits_odds():
	print("TRAIT ODDS FOR CURRENT LUCK LEVEL :")
	var total = 0.0
	for t in ODDS_GEN.TRAITS:
		var computed_odd = compute_luck_for_trait(t)
		t.computed_odd = computed_odd
		print(t.name + " odd: " + str(computed_odd))
		total += computed_odd
	print("TOTAL ODDS : " + str(total))
	if str(total) != "1.0":
		push_error("total computed odds does not sum up to 1 but " + str(total))

static func save():
	var data_file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	data_file.store_var(luck_rarity_level)
	data_file.store_var(luck_rank_level)
	data_file.store_var(luck_trait_level)
	data_file.close()

static func read():
	if not FileAccess.file_exists(SAVE_PATH):
		save()
	else:
		var data_file = FileAccess.open(SAVE_PATH, FileAccess.READ)
		
		luck_rarity_level = data_file.get_var()
		luck_rank_level = data_file.get_var()
		luck_trait_level = data_file.get_var()
		
		if luck_rarity_level > luck_rarity_level_max:
			luck_rarity_level = luck_rarity_level_max
		
		if luck_rank_level > luck_rank_level_max:
			luck_rank_level = luck_rank_level_max
		
		if luck_trait_level > luck_trait_level_max:
			luck_trait_level = luck_trait_level_max
		
		data_file.close()
