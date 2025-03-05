extends Node

var scene_to_load: String = "res://scenes/shop/shop.tscn"

var debug_mode = false

func _ready():
	if !debug_mode:
		get_tree().change_scene_to_file("res://loadingScreen/LoadingScreen.tscn")

func switch_to_scene(_str_path):
	scene_to_load = _str_path
	get_tree().change_scene_to_file("res://loadingScreen/LoadingScreen.tscn")
