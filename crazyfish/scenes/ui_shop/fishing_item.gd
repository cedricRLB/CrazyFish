extends Control

@export var fishing_item: FishingItem

func _ready() -> void:
	if fishing_item:
		fishing_item.connect("fishing_items_changed", init_visual)
		init_visual()

func init_visual() -> void:
	%Label.text = fishing_item.name
	%Description.text = fishing_item.description
	if fishing_item.locked:  #l'item est verrouillé
		%MainButton.text = "Locked"
		%MainButton.disabled = true
		%LockedPanel.show()
	elif !fishing_item.possesed: #l'item est achetable
		%MainButton.text = "BUY " + str(fishing_item.price)
		%MainButton.disabled = false
	else:
		if fishing_item.equiped:
			%MainButton.text = "Equiped"
			%MainButton.disabled = true
		else:
			%MainButton.text = "Equip"
			%MainButton.disabled = false


func _on_main_button_pressed() -> void:
	if fishing_item && !fishing_item.locked:
		if !fishing_item.possesed:
			pass # TODO faire payer l'item
			fishing_item.set_possesion()
			return
		if !fishing_item.equiped:
			fishing_item.set_equiped_to(true)
			return
