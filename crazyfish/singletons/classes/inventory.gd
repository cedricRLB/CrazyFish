class_name Inventory

const SAVE_PATH = "user://CrazyFishInventoryData.save"

static var items_raw: Array = []

static func _init() -> void:
	read()

static func add_item(p_item):
	items_raw.push_back(p_item)
	save()

static func save():
	var data_file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	data_file.store_var(items_raw.size())
	for i in items_raw:
		var instance_info : Dictionary = i.get_as_dict()
		data_file.store_var(instance_info)
	data_file.close()

static func read():
	if not FileAccess.file_exists(SAVE_PATH):
		save()
	else:
		var data_file = FileAccess.open(SAVE_PATH, FileAccess.READ)
		
		items_raw = []
		var items_array: int = data_file.get_var()
		for i in items_array:
			var item_info = data_file.get_var()
			var item = dict_to_inst(item_info)
			if item:
				add_item(item)
		print("INVENTORY CONTENT :")
		print(items_raw)
		data_file.close()
