class_name Inventory

const SAVE_PATH = "user://CrazyFishInventoryData.save"

static var fishs: Dictionary = {}

static func _init() -> void:
	read()

static func add_fish(p_fish: FishParam):
	if p_fish && p_fish.rank !=null && p_fish.rarity != null:
		var key_string = p_fish.rarity.name + "_" + p_fish.name + "_" + p_fish.rank.name
		if fishs.has(key_string):
			fishs[key_string]+= 1
		else:
			fishs[key_string] = 1
		save()
	else:
		push_error("Add_fish in inventory error; fish, fish's rank or rarity is null")

static func get_fish_amount(p_fish: FishParam):
	if p_fish && p_fish.rank !=null && p_fish.rarity != null:
		var rarity_level = fishs.get_or_add(p_fish.rarity.name, {})
		var fish_level = rarity_level.get_or_add(p_fish.name, {})
		var rank_level = fish_level.get_or_add(p_fish.rank.name, 0)
		return rank_level
	push_error("Get_fish_amount in inventory error; fish, fish's rank or rarity is null")
	return 0

static func save():
	var data_file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	data_file.store_var(fishs)
	data_file.close()

static func read():
	if not FileAccess.file_exists(SAVE_PATH):
		save()
	else:
		var data_file = FileAccess.open(SAVE_PATH, FileAccess.READ)
		
		fishs = data_file.get_var()
		print(fishs)
		data_file.close()
