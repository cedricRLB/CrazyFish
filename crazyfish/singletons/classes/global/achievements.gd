class_name Achievements

const SAVE_PATH = "user://achievements/"

static var cash_won: int = 0
static var cash_spent: int = 0
static var fishs_fished: int = 0
static var fishs_sold: int = 0

static func _init() -> void:
	read()

static func save():
	var data_file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	data_file.store_var(cash_won)
	data_file.store_var(cash_spent)
	data_file.store_var(fishs_fished)
	data_file.store_var(fishs_sold)
	data_file.close()

static func read():
	if not FileAccess.file_exists(SAVE_PATH):
		save()
	else:
		var data_file = FileAccess.open(SAVE_PATH, FileAccess.READ)
		
		cash_won = data_file.get_var()
		cash_spent = data_file.get_var()
		fishs_fished = data_file.get_var()
		fishs_sold = data_file.get_var()
		
		data_file.close()
