extends Control

signal minigame_won
signal minigame_lost

var orb_speed : int = 40 # amount of loop per minute

var min_orb_value : int = -60
var max_orb_value : int = 47

var min_slot_value : int = -45
var max_slot_value : int = 45

var ammount_of_success : int = 3

var tween : Tween = null

func _ready() -> void:
	$minigame_success_slots.initialise(ammount_of_success)
	start_minigame_round()

func start_tween() -> void:
	%Orb.position.x = min_orb_value
	tween = self.create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS).set_loops()
	tween.tween_property(%Orb, "position:x", max_orb_value, 60.0/orb_speed).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(%Orb, "position:x", min_orb_value, 60.0/orb_speed).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)

func _process(delta):
	if Input.is_action_just_pressed("main_action") && tween != null:
		tween.pause()
		var median = %orb_border.size.x/2
		if(%orb_border.position.x - median <= %Orb.position.x
		&& %Orb.position.x <= %orb_border.position.x + median):
			# successfully landed a point
			$minigame_success_slots.add_success()
			if($minigame_success_slots.is_won()):
				minigame_won.emit()
				self.queue_free()
			else:
				start_minigame_round()
		else:
			# minigame failed
			minigame_lost.emit()
			self.queue_free()

func start_minigame_round():
	var result = randi_range(min_slot_value, max_slot_value)
	%orb_border.position.x = result
	start_tween()
