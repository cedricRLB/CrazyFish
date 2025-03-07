extends Node

var array_active_musics = []

func play_SFX(str_stream, p_pitch_scale = null) -> void:
	var instance = AudioStreamPlayer2D.new()
	instance.stream = load(str_stream)
	add_child(instance)
	if !GLOB_SAVE.save_dict["opt_sfx"]:
		instance.volume_db = -80
	if p_pitch_scale != null:
		instance.pitch_scale = p_pitch_scale
	instance.play()

func play_music(str_stream, p_pitch_scale = null) -> void:
	var instance = AudioStreamPlayer2D.new()
	instance.stream = load(str_stream)
	add_child(instance)
	if !GLOB_SAVE.save_dict["opt_music"]:
		instance.volume_db = -80
	if p_pitch_scale != null:
		instance.pitch_scale = p_pitch_scale
	instance.play()
	array_active_musics.push_back(instance)

func kill_musics():
	for i in array_active_musics:
		if is_instance_valid(i):
			i.queue_free()
			array_active_musics.erase(i)
		else:
			array_active_musics.erase(i)

func mute_music():
	for i in array_active_musics:
		if is_instance_valid(i):
			i.volume_db = -80

func unmute_music():
	for i in array_active_musics:
		if is_instance_valid(i):
			i.volume_db = 0
