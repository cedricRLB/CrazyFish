extends Node

signal init_finished

var fish_resources = {}

const BASE_DIR = "res://singletons/resources/fishs/"
var FISHS_DIRECTORIES = [
	"0",
	"1",
	"2"
]

func _init() -> void:
	await load_all_fish_resources()
	init_finished.emit()

func load_all_fish_resources():
	for path_extra in FISHS_DIRECTORIES:
		var dir = DirAccess.open(BASE_DIR + path_extra)
		if dir:
			dir.list_dir_begin()
			var file_name = dir.get_next()
			while file_name != "":
				if file_name.ends_with(".tres"):
					var fish_resource: FishParam = load(BASE_DIR + path_extra + "/" + file_name)
					var _RID = str(fish_resource.world_enum_value) + "_" +str(fish_resource.rarity_enum_value) + "_" + str(file_name)
					fish_resource.initialize(_RID)
					if fish_resources.has(_RID):
						printerr("fish_generator: fish resource '" + fish_resource.name + "' is already existing in dictionary, replacing the value")
					fish_resources[_RID] = fish_resource
				file_name = dir.get_next()
				
			dir.list_dir_end()
	print(fish_resources)

func get_instance_of_fish(p_fish: FishParam):
	return get_instance_of_fish_by_rid(p_fish._RID)

func get_instance_of_fish_by_rid(p_RID: String):
	var fish_param: FishParam = fish_resources.get(p_RID)
	if fish_param:
		var return_obj = fish_param.duplicate(true)
		return_obj._RID = fish_param._RID
		return_obj.rarity = fish_param.rarity
		return_obj.world_of_origin = fish_param.world_of_origin
		return return_obj
