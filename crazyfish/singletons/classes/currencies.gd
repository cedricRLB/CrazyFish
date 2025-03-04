class_name Currencies

const SAVE_PATH = "user://CrazyFishCurrenciesData.save"

static var cash: int
static var gems: int

static func _init() -> void:
	read()

static func save():
	var data_file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	data_file.store_var(cash)
	data_file.store_var(gems)
	data_file.close()

static func read():
	if not FileAccess.file_exists(SAVE_PATH):
		save()
	else:
		var data_file = FileAccess.open(SAVE_PATH, FileAccess.READ)
		
		cash = data_file.get_var()
		gems = data_file.get_var()
		
		data_file.close()

static func have_enough_cash(p_cash_amount: int):
	return cash >= p_cash_amount

static func try_cash_transaction(p_cash_amount: int):
	if have_enough_cash(p_cash_amount):
		cash -= p_cash_amount
		save()
		return true
	return false

static func credit_cash(p_cash_amount: int):
	cash += p_cash_amount
	save()
	return true
