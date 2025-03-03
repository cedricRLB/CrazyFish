extends Node

signal init_finished

var fish_resources = [
]

var FISHS_DIRECTORIES = [
	"res://singletons/resources/fishs/0",
	"res://singletons/resources/fishs/1",
	"res://singletons/resources/fishs/2"
]

func _init() -> void:
	await load_all_fish_resources()
	init_finished.emit()

func load_all_fish_resources():
	for path in FISHS_DIRECTORIES:
		var dir = DirAccess.open(path)
		if dir:
			dir.list_dir_begin()
			var file_name = dir.get_next()
			while file_name != "":
				if file_name.ends_with(".tres"):
					var fish_resource = load(path + "/" + file_name)
					fish_resource.initialize()
					fish_resources.append(fish_resource)
				file_name = dir.get_next()
				
			dir.list_dir_end()
