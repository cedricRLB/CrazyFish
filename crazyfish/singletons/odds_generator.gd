extends Node

signal luck_values_changed

############ Rarities
enum RARITIES_NAMES {BASIC, SILLY, RARE, BIZARRE, STAR, CRAZY}

var BASIC: Rarity = load("uid://bdnj4e5g3hjsp")
var SILLY: Rarity = load("uid://cmenlxfkprdr5")
var RARE: Rarity = load("uid://cqnpvc87160ok")
var BIZARRE: Rarity = load("uid://dsil1n6ujngjk")
var STAR: Rarity = load("uid://brdv0sv6vv4rt")
var CRAZY: Rarity = load("uid://cgwgpchxvr0ex")

var RARITIES = [BASIC, SILLY, RARE, BIZARRE, STAR, CRAZY]
###########

########### Ranks
enum RANKS_NAMES {I, II, III, IV, V}

var I: Rank = load("uid://qjhlcd3dly0i")
var II: Rank = load("uid://c8hoqc7llma2h")
var III: Rank = load("uid://cuh626vlnmj7n")
var IV: Rank = load("uid://ucmfqqhdbujw")
var V: Rank = load("uid://dvix0divpd3no")

var RANKS = [I, II, III, IV, V]
###########

########### Worlds
enum WORLDS_NAMES {LIGHTHOUSE, ATLANTIS, NUCLEAR_SEA}

var LIGHTHOUSE: World = load("uid://rf6apcm7gg7f")
var ATLANTIS: World = load("uid://dwfqafkmij4m4")
var NUCLEAR_SEA: World = load("uid://ded1egj67yh76")

var WORLDS: Array[World] = [LIGHTHOUSE, ATLANTIS, NUCLEAR_SEA]
###########

########### Traits
enum TRAITS_NAMES {NONE, STINKY, SHINY, GOLD, RAINBOW}

var NONE: Trait = load("uid://cpuhdfs3ox6q4")
var STINKY: Trait = load("uid://cab4nwk3m1888")
var SHINY: Trait = load("uid://bkyvs46pryhxh")
var GOLD: Trait = load("uid://dj71nrducrs7t")
var RAINBOW: Trait = load("uid://ckpvr8ciuiiiw")

var TRAITS = [NONE, STINKY, SHINY, GOLD, RAINBOW]
###########

########### VISITORS
enum VISITORS_NAMES {TIER1, TIER2, TIER3, TIER4, TIER5}

var TIER1: Visitor = load("uid://rp6rpdvbcvmr")
var TIER2: Visitor = load("uid://xe21wadtp725")
var TIER3: Visitor = load("uid://mxviggtixfel")
var TIER4: Visitor = load("uid://i3wqrlu7xt")
var TIER5: Visitor = load("uid://m87nkbkhrnt")

var VISITORS = [TIER1, TIER2, TIER3, TIER4, TIER5]
###########

var LUCKS = Lucks.new()

var SHOP_LUCKS

var INVENTORY

var CURRENT_WORLD = LIGHTHOUSE

func _ready() -> void:
	SHOP_LUCKS = ShopLucks.new()
	INVENTORY = Inventory.new()

func set_world(world: World):
	CURRENT_WORLD = world
	SCENE_MANAGER.switch_to_scene(world.scene)
