class_name ShopLucks

const SAVE_PATH = "user://CrazyFishShopData.save"

const luck_visitor_level_max: int = 50
const inventory_capacity_level_max: int = 10

static var luck_visitor_level: int = 0
static var inventory_capacity_level: int = 0

static var luck_visitor_level_temp: int = 0

static func _init() -> void:
	read()
	compute_actual_visitors_odds()

static func increment_luck(property: StringName) -> bool:
	match property:
		"visitor":
			luck_visitor_level += 1
			compute_actual_visitors_odds()
		_:
			print("invalid property " + property + " on function luck_values::increment_luck()")
			return false
	save()
	return true

static func compute_luck_for_visitor(p_visitor : Visitor):
	var alpha = (float(luck_visitor_level) + float(luck_visitor_level_temp)) / float(luck_visitor_level_max )
	var value = p_visitor.odd * (1 - alpha) + p_visitor.max_luck_odd * alpha
	return value

static func compute_actual_visitors_odds():
	print("VISITORS ODDS FOR CURRENT LUCK LEVEL :")
	var total = 0.0
	for v in ODDS_GEN.VISITORS:
		var computed_odd = compute_luck_for_visitor(v)
		v.computed_odd = computed_odd
		print(v.name + " odd: " + str(computed_odd))
		total += computed_odd
	print("TOTAL ODDS : " + str(total))
	if str(total) != "1.0":
		push_error("total computed odds does not sum up to 1 but " + str(total))

static func save():
	var data_file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	data_file.store_var(luck_visitor_level)
	data_file.close()

static func read():
	if not FileAccess.file_exists(SAVE_PATH):
		save()
	else:
		var data_file = FileAccess.open(SAVE_PATH, FileAccess.READ)
		
		luck_visitor_level = data_file.get_var()
		
		if luck_visitor_level > luck_visitor_level_max:
			luck_visitor_level = luck_visitor_level_max

		
		data_file.close()
