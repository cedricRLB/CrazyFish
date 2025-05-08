extends Control

var minigame = load("res://rngSystem/Minigame.tscn")

var rng_system = preload("res://rngSystem/rng.gd").new()

func _ready() -> void:
	pass

var rolled_fish : FishItem
func _on_button_pressed() -> void:
	rolled_fish = rng_system.roll()
	var instance = minigame.instantiate()
	instance.connect("minigame_won", minigame_won)
	%minigame_holder.add_child(instance)
	$Label.text = "you got a [color=blue]" + rolled_fish.fish_param.rarity.name + " " + rolled_fish.fish_param.name + "[/color] RANK [color=red]" + rolled_fish.fish_rank.name  + "[/color] [color=purple]" + rolled_fish.fish_trait.name + "[/color] | 1 in " + str(int(roundf(1/rolled_fish.get_total_odd())))

func minigame_won():
	ODDS_GEN.FISH_INVENTORY.add_fish(rolled_fish)

func _on_button_1000_pressed() -> void:
	var dict_res = rng_system.roll_multiple()
	$Label2.text = str(dict_res)
