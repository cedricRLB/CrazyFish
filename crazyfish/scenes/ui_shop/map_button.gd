extends Control

@export var selected_map: World

func _ready() -> void:
	if selected_map:
		%Label.text = selected_map.name
		if selected_map.texture != "":
			%MainButton.texture_normal = load(selected_map.texture)


func _on_main_button_pressed() -> void:
	ODDS_GEN.set_world(selected_map)
