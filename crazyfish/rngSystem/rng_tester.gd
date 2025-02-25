extends Control

var rng_system = preload("res://rngSystem/rng.gd").new()

func _ready() -> void:
	refresh_luck_texts()

func _on_button_pressed() -> void:
	var string_result = rng_system.roll()
	$Label.text = string_result


func _on_button_1000_pressed() -> void:
	var dict_res = rng_system.roll_multiple()
	$Label2.text = str(dict_res)


func _on_luck_1_pressed() -> void:
	Lucks.increment_luck("rarity")
	refresh_luck_texts()

func refresh_luck_texts():
	$HBoxContainer/luck1.text = "Rarity luck: " + str(Lucks.luck_rarity_level)
	$HBoxContainer/luck3.text = "Rank luck: " + str(Lucks.luck_rank_level) 

func _on_luck_3_pressed() -> void:
	Lucks.increment_luck("rank")
	refresh_luck_texts()
