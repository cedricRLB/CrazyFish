extends Node2D

@export var fish_resource: Resource

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Sprite2D.texture = load(fish_resource.texture)
