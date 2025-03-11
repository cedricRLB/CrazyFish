class_name Lucks

const SAVE_PATH = "user://CrazyFishLuckData.save"

static var equiped_fishing_rod: FishingItem
static var equiped_bait: FishingItem
static var equiped_hook: FishingItem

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

static func set_item_in_inventory(item: FishingItem):
	if item:
		match item.item_type:
			0: 
				if equiped_fishing_rod && equiped_fishing_rod._RID != item._RID:
					equiped_fishing_rod.set_equiped_to(false)
				equiped_fishing_rod = item
			1: 
				if equiped_bait && equiped_bait._RID != item._RID:
					equiped_bait.set_equiped_to(false)
				equiped_bait = item
			2: 
				if equiped_hook && equiped_hook._RID != item._RID:
					equiped_hook.set_equiped_to(false)
				equiped_hook = item
		compute_odds_after_change()
		ODDS_GEN.luck_values_changed.emit()

static func compute_luck_levels():
	luck_rarity_level = 0
	luck_rank_level = 0
	luck_trait_level = 0
	compute_luck_for_item(equiped_fishing_rod)
	compute_luck_for_item(equiped_bait)
	compute_luck_for_item(equiped_hook)

static func compute_luck_for_item(item: FishingItem):
	if item:
		luck_rarity_level += item.rarity_luck_stat
		luck_rank_level += item.rank_luck_stat
		luck_trait_level += item.trait_luck_stat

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
	data_file.store_var(equiped_fishing_rod)
	data_file.store_var(equiped_bait)
	data_file.store_var(equiped_hook)
	data_file.close()

static func read():
	if not FileAccess.file_exists(SAVE_PATH):
		save()
	else:
		var data_file = FileAccess.open(SAVE_PATH, FileAccess.READ)
		
		equiped_fishing_rod = data_file.get_var()
		equiped_bait = data_file.get_var()
		equiped_hook = data_file.get_var()
		
		data_file.close()

static func compute_odds_after_change():
	compute_luck_levels()
	compute_actual_rarities_odds()
	compute_actual_ranks_odds()
	compute_actual_traits_odds()
