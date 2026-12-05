extends Control

@onready var clickSound:AudioStreamPlayer2D = $ClickSound
@onready var hoverSound:AudioStreamPlayer2D = $HoverSound

@export var tracks: Array[AudioStream] = []
var current_track_index: int = 0

func _ready() -> void:
	play_track(current_track_index)

func play_track(index: int) -> void:
	MusicManager.play_music(tracks[index], -5.0)

func _on_next_track_button_pressed() -> void:
	clickSound.play()
	current_track_index = (current_track_index + 1) % tracks.size()
	play_track(current_track_index)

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
	
func _on_music_button_mouse_entered() -> void:
	hoverSound.play()
