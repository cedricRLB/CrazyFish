class_name World
extends Resource

const SAVE_PATH = "user://worlds/"

@export var name: String = "none"
@export var price: float = 0.0
@export var travel_price: float = 0.0

@export var locked: bool #save variable

@export var texture: String = ""
@export var scene: String = "res://rngSystem/rng_tester.tscn"

var times_visited = 0 #save variable

func _save():
	var dir = DirAccess.open("user://")
	if dir:
		if !dir.dir_exists("worlds"):
			dir.make_dir("worlds")
	if name != "":
		var save_path = SAVE_PATH+name+".save"
		var data_file = FileAccess.open(save_path, FileAccess.WRITE)
		data_file.store_var(locked)
		data_file.store_var(times_visited)
		data_file.close()

func _load():
	var save_path = SAVE_PATH+name+".save"
	if not FileAccess.file_exists(save_path):
		_save()
	else:
		var data_file = FileAccess.open(save_path, FileAccess.READ)
		
		locked = data_file.get_var()
		times_visited = data_file.get_var()
		
		data_file.close()
