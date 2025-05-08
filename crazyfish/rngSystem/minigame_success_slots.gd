extends HBoxContainer

var slots_array : Array[Control]
var needed_success: int
var success_count: int = 0

func initialise(amount_of_success: int) -> void:
	for i in amount_of_success:
		var copy = %slot.duplicate()
		add_child(copy)
		slots_array.append(copy)
	%slot.queue_free()
	needed_success = amount_of_success

func add_success():
	var node = slots_array[success_count]
	node.get_child(0).show()
	success_count += 1

func is_won():
	return success_count >= needed_success
