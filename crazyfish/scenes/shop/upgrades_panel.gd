extends Control

var is_developped = false

func _on_button_pressed() -> void:
	var tween = create_tween()
	if !is_developped :
		tween.tween_property(self, "position:x", -900, 0.5).set_trans(Tween.TRANS_BOUNCE).set_ease(Tween.EASE_OUT)
	else:
		tween.tween_property(self, "position:x", 0, 0.5).set_trans(Tween.TRANS_BOUNCE).set_ease(Tween.EASE_OUT)
	tween.play()
	is_developped = !is_developped
