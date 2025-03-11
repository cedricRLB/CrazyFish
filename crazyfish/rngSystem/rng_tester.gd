extends Control

var rng_system = preload("res://rngSystem/rng.gd").new()

func _ready() -> void:
	pass

func _on_button_pressed() -> void:
	var string_result = rng_system.roll()
	$Label.text = string_result


func _on_button_1000_pressed() -> void:
	var dict_res = rng_system.roll_multiple()
	$Label2.text = str(dict_res)
