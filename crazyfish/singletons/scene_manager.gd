extends Node

var scene_to_load: String = "res://scenes/shop/shop.tscn"

var debug_mode = true

func _ready():
	if !debug_mode:
		get_tree().change_scene_to_file("res://loadingScreen/LoadingScreen.tscn")
		var audio_stream_player = AudioStreamPlayer2D.new()
func switch_to_scene(_str_path):
	scene_to_load = _str_path
	get_tree().change_scene_to_file("res://loadingScreen/LoadingScreen.tscn")
