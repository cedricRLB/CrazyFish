extends CharacterBody2D

@export var movement_speed : float = 500
var character_direction : Vector2

func _process(delta: float) -> void:
	character_direction.x = Input.get_axis("move_left", "move_right")
	character_direction.y = Input.get_axis("move_up", "move_down")
	
	if character_direction.x > 0 : %Sprite.flip_h = false
	if character_direction.x < 0 : %Sprite.flip_h = true
	
	if character_direction:
		velocity = character_direction * movement_speed
		if %Sprite.animation != "Walking" : $Sprite.animation = "Walking"
	else:
		velocity = velocity.move_toward(Vector2.ZERO, movement_speed)
		if %Sprite.animation != "Idle" : $Sprite.animation = "Idle"
	move_and_slide()
