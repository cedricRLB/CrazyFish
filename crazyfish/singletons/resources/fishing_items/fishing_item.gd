extends Resource
class_name FishingItem

signal fishing_items_changed

@export var name: String
@export var description: String

@export var equiped: bool #save variable

@export var price: int
@export var item_type: GLOB_SAVE.ITEM_TYPE

@export var rarity_luck_stat: int
@export var rank_luck_stat: int
@export var trait_luck_stat: int

var _RID

func initialize(p_rid: String):
	self._RID = p_rid

func set_equiped_to(p_equiped: bool):
	equiped = p_equiped
	if equiped:
		replace_equiped_in_lucks_inventory()

func replace_equiped_in_lucks_inventory():
	Lucks.set_item_in_inventory(self)
