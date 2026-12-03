extends Control

@onready var clickSound:AudioStreamPlayer2D = $ClickSound
@onready var hoverSound:AudioStreamPlayer2D = $HoverSound

func _on_play_button_pressed() -> void:
	clickSound.play()
	await clickSound.finished
	SceneTransition.change_scene("res://Scene/Level.tscn")

	
func _on_quit_button_pressed() -> void:
	clickSound.play()
	await clickSound.finished
	get_tree().quit()
	
	
func _on_quit_button_mouse_entered() -> void:
	hoverSound.play()
	
func _on_play_button_mouse_entered() -> void:
	hoverSound.play()
