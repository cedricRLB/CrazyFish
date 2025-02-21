extends Control

var loadingScreen = preload("res://loadingScreen/LoadingScreen.tscn")

var old_actual_scene = null
var actual_scene_instance = null

func _ready():
	#AudioManager.killMusics()
	actual_scene_instance = loadingScreen.instantiate()
	self.add_child(actual_scene_instance)


func swichToScene(scene_name):
	var final_scene = null
	match scene_name:
		"game":
			final_scene = get("gameScene")
		"landing":
			final_scene = get("mainMenu")
	if(final_scene):
		#AudioManager.kill_musics()
		old_actual_scene = actual_scene_instance
		actual_scene_instance = final_scene.instantiate()
		actual_scene_instance.hide()
		self.add_child(actual_scene_instance)
		#var trans_instance = transition.instantiate()
		#self.add_child(trans_instance)
	else:
		print("error: scene " + scene_name + " not found")

func halfTransitionned():
	if old_actual_scene:
		old_actual_scene.queue_free()
	actual_scene_instance.show()
