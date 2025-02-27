extends Node

var odds_array = []

var COMMON = Rarity.new("common", 0.58, 0.25)
var UNCOMMON = Rarity.new("uncommon", 0.21, 0.24)
var RARE = Rarity.new("rare", 0.109, 0.2)
var EPIC = Rarity.new("epic", 0.06, 0.15)
var LEGENDARY =  Rarity.new("legendary", 0.028, 0.1)
var INSANE = Rarity.new("insane", 0.012, 0.05)
var CRAZY_MAD = Rarity.new("crazy mad", 0.001, 0.01)

var RARITIES = [
	COMMON,
	UNCOMMON,
	RARE,
	EPIC,
	LEGENDARY,
	INSANE,
	CRAZY_MAD
] 

var I = Rank.new("I", 0.6, 0.4, 1, 1)
var II = Rank.new("II", 0.25, 0.25, 1.2, 1.1)
var III = Rank.new("III", 0.1, 0.15, 1.5, 1.2)
var IV = Rank.new("IV", 0.049, 0.19, 2, 1.3)
var V = Rank.new("V", 0.001, 0.01, 5, 1.5)

var RANKS = [I, II, III, IV, V]

var LUCKS

var INVENTORY

func _ready() -> void:
	LUCKS = Lucks.new()
	INVENTORY = Inventory.new()
	define_fishs()
	if str(Rarity.odd_sum) != str(1):
		push_error("total rarity odds does not sum up to 1 but " + str(Rarity.odd_sum))
	if str(Rarity.odd_max_sum) != str(1):
		push_error("total rarity max odds does not sum up to 1 but " + str(Rarity.odd_max_sum))

func define_fishs():
	Fish.new("goldfish", 1, "res://icon.svg", "res://assets/models/proto-poisson.glb", COMMON, 0.7)
	Fish.new("poopfish", 1.1, "res://icon.svg", "res://assets/models/proto-poisson.glb", COMMON, 0.3)
	
	Fish.new("dogfish", 1.2, "res://icon.svg", "res://assets/models/proto-poisson.glb", UNCOMMON, 0.5)
	Fish.new("tablefish", 1.3, "res://icon.svg", "res://assets/models/proto-poisson.glb", UNCOMMON, 0.5)
	
	Fish.new("wheelfish", 1.4, "res://icon.svg", "res://assets/models/proto-poisson.glb", RARE, 1)
	
	Fish.new("knifefish", 1.5, "res://icon.svg", "res://assets/models/proto-poisson.glb", EPIC, 1)
	
	Fish.new("sawfish", 1.6, "res://icon.svg", "res://assets/models/proto-poisson.glb", LEGENDARY, 1)
	
	Fish.new("basicshark", 1.7, "res://icon.svg", "res://assets/models/proto-poisson.glb", INSANE, 1)
	
	Fish.new("mugfish", 1.8, "res://icon.svg", "res://assets/models/proto-poisson.glb", CRAZY_MAD, 0.9)
	Fish.new("cowfish", 1.9, "res://icon.svg", "res://assets/models/proto-poisson.glb", CRAZY_MAD, 0.1)
