class_name Currencies

const SAVE_PATH = "user://CrazyFishCurrenciesData.save"

static var gold: int

static func _init() -> void:
	read()

static func save():
	var data_file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	data_file.store_var(gold)
	data_file.close()

static func read():
	if not FileAccess.file_exists(SAVE_PATH):
		save()
	else:
		var data_file = FileAccess.open(SAVE_PATH, FileAccess.READ)
		
		gold = data_file.get_var()
		
		data_file.close()
