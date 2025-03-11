extends Control

var is_developped = false

enum TYPES {FISHING_RODS, BAITS, HOOKS}

var fishing_item_ui_panel = preload("res://scenes/ui_shop/fishing_item.tscn")

func _ready() -> void:
	feed_scroll_containers()
	actualise_score_values()
	ODDS_GEN.luck_values_changed.connect(actualise_score_values)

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


func _on_button_pressed() -> void:
	var tween = create_tween()
	if !is_developped :
		tween.tween_property(self, "position:x", -self.size.x, 0.5).set_trans(Tween.TRANS_BOUNCE).set_ease(Tween.EASE_OUT)
	else:
		tween.tween_property(self, "position:x", 0, 0.5).set_trans(Tween.TRANS_BOUNCE).set_ease(Tween.EASE_OUT)
	tween.play()
	is_developped = !is_developped

func actualise_score_values() -> void:
	%RareScoreValue.text = str(Lucks.luck_rarity_level)
	%RankScoreValue.text = str(Lucks.luck_rank_level)
	%TraitScoreValue.text = str(Lucks.luck_trait_level)
