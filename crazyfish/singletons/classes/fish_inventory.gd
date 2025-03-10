class_name Inventory

const SAVE_PATH = "user://CrazyFishInventorysData.save"

static var fishs: Dictionary = {}

static func _init() -> void:
	read()

static func add_fish(p_fish: FishParam):
	if p_fish._RID != null && p_fish.rank_enum_value != null && p_fish.trait_enum_value != null:
		var key_string = str(p_fish._RID)
		var key_string_2 = p_fish.rank_enum_value
		var key_string_3 = p_fish.trait_enum_value
		if key_string != "" && key_string_2 != null && key_string_3 != null:
			fishs.get_or_add(key_string, {})
			fishs[key_string].get_or_add(key_string_2, {})
			fishs[key_string][key_string_2].get_or_add(key_string_3, 0)
			fishs[key_string][key_string_2][key_string_3] += 1
			save()
			return
	push_error("Add_fish in inventory error; fish, fish's rank or rarity is null")

static func get_fish_amount(p_fish: FishParam):
	if p_fish._RID != null && p_fish.rank_enum_value != null && p_fish.trait_enum_value != null:
		var key_string = str(p_fish._RID)
		var key_string_2 = p_fish.rank_enum_value
		var key_string_3 = p_fish.trait_enum_value
		if key_string != "" && key_string_2 != null && key_string_3 != null:
			fishs.get_or_add(key_string, {})
			fishs[key_string].get_or_add(key_string_2, {})
			return fishs[key_string][key_string_2].get_or_add(key_string_3, 0)
	push_error("Get_fish in inventory error; fish, fish's rank or rarity is null")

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
		print("INVENTORY CONTENT :")
		print(fishs)
		data_file.close()

static func get_dictionary_for_RID(p_RID: String):
	var result_dictionary =  fishs.get(p_RID)
	return result_dictionary
