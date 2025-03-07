extends Resource
class_name FishingItem

enum TYPES {FISHING_RODS, BAITS, HOOKS}

@export var name: String
@export var description: String

@export var possesed: bool
@export var locked: bool

@export var price: int
@export var item_type: TYPES

@export var rarity_luck_stat: int
@export var rank_luck_stat: int
@export var trait_luck_stat: int

var _RID

func initialize(p_rid: String):
	self._RID = p_rid
