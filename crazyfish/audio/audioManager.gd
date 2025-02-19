extends Node

var arrayActiveMusics = []

func playSFX(strStream, p_pitch_scale = null) -> void:
	var instance = AudioStreamPlayer2D.new()
	instance.stream = load(strStream)
	add_child(instance)
	if !GS.save_dict["opt_sfx"]:
		instance.volume_db = -80
	if p_pitch_scale != null:
		instance.pitch_scale = p_pitch_scale
	instance.play()

func playMusic(strStream, p_pitch_scale = null) -> void:
	var instance = AudioStreamPlayer2D.new()
	instance.stream = load(strStream)
	add_child(instance)
	if !GS.save_dict["opt_music"]:
		instance.volume_db = -80
	if p_pitch_scale != null:
		instance.pitch_scale = p_pitch_scale
	instance.play()
	arrayActiveMusics.push_back(instance)

func killMusics():
	for i in arrayActiveMusics:
		if is_instance_valid(i):
			i.queue_free()
			arrayActiveMusics.erase(i)
		else:
			arrayActiveMusics.erase(i)

func muteMusics():
	for i in arrayActiveMusics:
		if is_instance_valid(i):
			i.volume_db = -80

func unmuteMusics():
	for i in arrayActiveMusics:
		if is_instance_valid(i):
			i.volume_db = 0
