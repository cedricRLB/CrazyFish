extends Node

signal init_finished

var item_resources = {}

const BASE_DIR = "res://singletons/resources/fishing_items/"
var FISHS_DIRECTORIES = [
	"baits",
	"fishing_rods",
	"hooks"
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
					var fish_item_resource: FishingItem = load(BASE_DIR + path_extra + "/" + file_name)
					var _RID = str(fish_item_resource.item_type) + "_" + str(file_name)
					fish_item_resource.initialize(_RID)
					if item_resources.has(_RID):
						printerr("item_generator: fishing item resource '" + fish_item_resource.name + "' is already existing in dictionary, replacing the value")
					if item_resources.has(fish_item_resource.item_type):
						item_resources[fish_item_resource.item_type][_RID] = fish_item_resource
					else :
						item_resources[fish_item_resource.item_type] = {}
						item_resources[fish_item_resource.item_type][_RID] = fish_item_resource
				file_name = dir.get_next()
			dir.list_dir_end()
	print(item_resources)
