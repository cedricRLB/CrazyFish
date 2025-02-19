extends Control

var loadingScreen = preload("res://loadingScreen/loadingScreen.tscn")

var oldActualScene = null
var actualSceneInstance = null

func _ready():
	#AudioManager.killMusics()
	actualSceneInstance = loadingScreen.instantiate()
	self.add_child(actualSceneInstance)


func swichToScene(sceneName):
	var finalScene = null
	match sceneName:
		"game":
			finalScene = get("gameScene")
		"landing":
			finalScene = get("mainMenu")
	if(finalScene):
		#AudioManager.killMusics()
		oldActualScene = actualSceneInstance
		actualSceneInstance = finalScene.instantiate()
		actualSceneInstance.hide()
		self.add_child(actualSceneInstance)
		#var transInstance = transition.instantiate()
		#self.add_child(transInstance)
	else:
		print("error: scene " + sceneName + " not found")

func halfTransitionned():
	if oldActualScene:
		oldActualScene.queue_free()
	actualSceneInstance.show()
