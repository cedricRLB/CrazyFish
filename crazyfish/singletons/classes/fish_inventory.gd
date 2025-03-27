class_name Inventory

const SAVE_PATH = "user://CrazyFishInventoryData.save"

static var fishs_raw: Array[FishItem] = []

static func _init() -> void:
	read()

static func add_fish(p_fish: FishItem):
	fishs_raw.push_back(p_fish)
	save()

static func save():
	var data_file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	data_file.store_var(fishs_raw.size())
	for i in fishs_raw:
		var instance_info : Dictionary = i.get_as_dict()
		data_file.store_var(instance_info)
	data_file.close()

static func read():
	if not FileAccess.file_exists(SAVE_PATH):
		save()
	else:
		var data_file = FileAccess.open(SAVE_PATH, FileAccess.READ)
		
		fishs_raw = []
		var fishs_amount: int = data_file.get_var()
		for i in fishs_amount:
			var fish_info = data_file.get_var()
			var fish_item: FishItem = dict_to_inst(fish_info)
			if fish_item:
				add_fish(fish_item)
		print("INVENTORY CONTENT :")
		print(fishs_raw)
		data_file.close()
