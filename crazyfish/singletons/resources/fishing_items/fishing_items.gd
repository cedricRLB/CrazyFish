extends Resource
class_name FishingItem

const SAVE_PATH = "user://items/"

enum TYPES {FISHING_RODS, BAITS, HOOKS}

signal fishing_items_changed

@export var name: String
@export var description: String

@export var possesed: bool  #save variable
@export var locked: bool 	#save variable
@export var equiped: bool #save variable

@export var price: int
@export var item_type: TYPES

@export var rarity_luck_stat: int
@export var rank_luck_stat: int
@export var trait_luck_stat: int

var _RID

func initialize(p_rid: String):
	self._RID = p_rid
	_load()

func _save():
	var dir = DirAccess.open("user://")
	if dir:
		if !dir.dir_exists("items"):
			dir.make_dir("items")
	if name != "":
		var save_path = SAVE_PATH+name+".save"
		var data_file = FileAccess.open(save_path, FileAccess.WRITE)
		data_file.store_var(possesed)
		data_file.store_var(locked)
		data_file.store_var(equiped)
		data_file.close()
	else:
		printerr("Fishing item resource name with rid: "+str(_RID)+ " is not defined")
	fishing_items_changed.emit()

func _load():
	var save_path = SAVE_PATH+name+".save"
	if not FileAccess.file_exists(save_path):
		_save()
	else:
		var data_file = FileAccess.open(save_path, FileAccess.READ)
		
		possesed = data_file.get_var()
		locked = data_file.get_var()
		equiped = data_file.get_var()
		if(equiped):
			replace_equiped_in_lucks_inventory()
		
		data_file.close()

func set_possesion():
	possesed = true
	_save()

func set_locked_false():
	locked = false
	_save()

func set_equiped_to(p_equiped: bool):
	equiped = p_equiped
	if equiped:
		replace_equiped_in_lucks_inventory()
	_save()

func replace_equiped_in_lucks_inventory():
	Lucks.set_item_in_inventory(self)
