extends Node

var last_checkpoint_pos: Vector2 = Vector2.ZERO
var has_checkpoint: bool = false
var level = 1
var level1_spawn := Vector2(0, 275)
var level2_spawn := Vector2(0, 0)

func set_checkpoint(new_pos: Vector2) -> void:
	last_checkpoint_pos = new_pos
	has_checkpoint = true

func reset_checkpoints() -> void:
	has_checkpoint = false
	last_checkpoint_pos = Vector2.ZERO
	
func nextLevel() -> void:
	if level == 1:
		SceneTransition.change_scene("res://Scene/Level_new.tscn")
		last_checkpoint_pos = Vector2.ZERO
