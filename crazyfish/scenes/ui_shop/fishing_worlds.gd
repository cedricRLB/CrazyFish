extends Control

var is_developped = false
var map_item_ui_panel = preload("res://scenes/ui_shop/map_button.tscn")

func _ready() -> void:
	feed_map_container()

func feed_map_container():
	remove_childs_of_node(%MapContainer)
	for i in ODDS_GEN.WORLDS:
		var instance = map_item_ui_panel.instantiate()
		instance.selected_map = i
		%MapContainer.add_child(instance)


func remove_childs_of_node(node: Control):
	for n in node.get_children():
		node.remove_child(n)
		n.queue_free()


func _on_button_pressed() -> void:
	var tween = create_tween()
	if !is_developped :
		tween.tween_property(self, "position:x", -self.size.x, 0.5).set_trans(Tween.TRANS_BOUNCE).set_ease(Tween.EASE_OUT)
	else:
		tween.tween_property(self, "position:x", 0, 0.5).set_trans(Tween.TRANS_BOUNCE).set_ease(Tween.EASE_OUT)
	tween.play()
	is_developped = !is_developped
