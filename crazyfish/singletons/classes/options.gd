class_name Options

const SAVE_PATH = "user://CrazyFishOptionsData.save"

static var is_sfx_enabled = false
static var is_music_enabled = false

static func _init() -> void:
	read()

static func save():
	var data_file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	data_file.store_var(is_sfx_enabled)
	data_file.store_var(is_music_enabled)
	data_file.close()

static func read():
	if not FileAccess.file_exists(SAVE_PATH):
		save()
	else:
		var data_file = FileAccess.open(SAVE_PATH, FileAccess.READ)
		
		is_sfx_enabled = data_file.get_var()
		is_music_enabled = data_file.get_var()
		data_file.close()
