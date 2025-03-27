class_name FishParam
extends Resource

@export var name: String = ""
@export var description: String = ""
@export var price: float = 1.0
@export var texture: String

@export var world_enum_value: ODDS_GEN.WORLDS_NAMES
@export var rarity_enum_value: ODDS_GEN.RARITIES_NAMES

var _RID: String

var world_of_origin: World
var rarity: Rarity

func initialize(p_rid: String):
	self._RID = p_rid
	world_of_origin = ODDS_GEN.WORLDS[world_enum_value]
	rarity = ODDS_GEN.RARITIES[rarity_enum_value]
	rarity.add_fish(self)
