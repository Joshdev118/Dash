extends Area2D

@onready var respawn_point: Marker2D = $RespawnPoint
@onready var sprite2D: Sprite2D = $Sprite2D
var is_activated: bool = false

const tent = preload("res://tent.png")
const tentLit = preload("res://tent-lit.png")

func _on_body_entered(body: Node2D) -> void:
	if is_activated:
		return
	# Make sure your Player node is in the "player" group
	if body.is_in_group("player"):
		activate()

func activate() -> void:
	is_activated = true
	var spawn_pos = respawn_point.global_position if respawn_point else global_position
	GameManager.set_checkpoint(spawn_pos)
	sprite2D.texture = tentLit
