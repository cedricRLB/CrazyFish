extends Control

enum TYPES {FISHING_RODS, BAITS, HOOKS}

var fishing_item_ui_panel = preload("res://scenes/ui_shop/fishing_item.tscn")

func _ready() -> void:
	feed_scroll_containers()

func feed_scroll_containers():
	remove_childs_of_node(%FRList)
	for i in ITEMS_GEN.item_resources[TYPES.FISHING_RODS]:
		var instance = fishing_item_ui_panel.instantiate()
		instance.fishing_item = ITEMS_GEN.item_resources[TYPES.FISHING_RODS][i]
		%FRList.add_child(instance)
	
	remove_childs_of_node(%HList)
	for i in ITEMS_GEN.item_resources[TYPES.HOOKS]:
		var instance = fishing_item_ui_panel.instantiate()
		instance.fishing_item = ITEMS_GEN.item_resources[TYPES.HOOKS][i]
		%HList.add_child(instance)
	
	remove_childs_of_node(%BList)
	for i in ITEMS_GEN.item_resources[TYPES.BAITS]:
		var instance = fishing_item_ui_panel.instantiate()
		instance.fishing_item = ITEMS_GEN.item_resources[TYPES.BAITS][i]
		%BList.add_child(instance)

func remove_childs_of_node(node: Control):
	for n in node.get_children():
		node.remove_child(n)
		n.queue_free()
