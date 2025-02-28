extends Node



var odds_array = []

############ Rarities
enum RARITIES_NAMES {COMMON, UNCOMMON, RARE, EPIC, LEGENDARY, INSANE, CRAZY_MAD}

var COMMON: Rarity = load("res://singletons/resources/rarities/common.tres")
var UNCOMMON: Rarity = load("res://singletons/resources/rarities/uncommon.tres")
var RARE: Rarity = load("res://singletons/resources/rarities/rare.tres")
var EPIC: Rarity = load("res://singletons/resources/rarities/epic.tres")
var LEGENDARY: Rarity = load("res://singletons/resources/rarities/legendary.tres")
var INSANE: Rarity = load("res://singletons/resources/rarities/insane.tres")
var CRAZY_MAD: Rarity = load("res://singletons/resources/rarities/crazy_mad.tres")

var RARITIES = [COMMON, UNCOMMON, RARE, EPIC, LEGENDARY, INSANE, CRAZY_MAD]
###########

########### Ranks
var I: Rank = load("res://singletons/resources/ranks/I.tres")
var II: Rank = load("res://singletons/resources/ranks/II.tres")
var III: Rank = load("res://singletons/resources/ranks/III.tres")
var IV: Rank = load("res://singletons/resources/ranks/IV.tres")
var V: Rank = load("res://singletons/resources/ranks/V.tres")

var RANKS = [I, II, III, IV, V]
###########

########### Worlds
enum WORLDS_NAMES {LIGHTHOUSE, ATLANTIS, NUCLEAR_SEA}

var LIGHTHOUSE: World = load("res://singletons/resources/worlds/0_lighthouse.tres")
var ATLANTIS: World = load("res://singletons/resources/worlds/1_atlantis.tres")
var NUCLEAR_SEA: World = load("res://singletons/resources/worlds/2_nuclear_sea.tres")

var WORLDS: Array[World] = [LIGHTHOUSE, ATLANTIS, NUCLEAR_SEA]
###########

########### Traits
enum TRAITS_NAMES {NONE, STINKY, SHINY, GOLD, GLITTERY}

var NONE: Trait = load("res://singletons/resources/traits/none.tres")
var STINKY: Trait = load("res://singletons/resources/traits/stinky.tres")
var SHINY: Trait = load("res://singletons/resources/traits/shiny.tres")
var GOLD: Trait = load("res://singletons/resources/traits/gold.tres")
var GLITTERY: Trait = load("res://singletons/resources/traits/glittery.tres")

var TRAITS = [NONE, STINKY, SHINY, GOLD, GLITTERY]
###########

var LUCKS

var INVENTORY

var CURRENT_WORLD = null

func _ready() -> void:
	LUCKS = Lucks.new()
	INVENTORY = Inventory.new()

func set_world():
	CURRENT_WORLD = LIGHTHOUSE
