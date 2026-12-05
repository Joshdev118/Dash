extends Node2D

var anchor_spawned: bool = false
var target_position: Vector2
var follow_speed = 5.0


@onready var teleport_sound: AudioStreamPlayer2D = $TeleportSound
@onready var tether_line: Line2D = $TetherLine
@onready var anchor = $Anchor
@onready var player: CharacterBody2D = get_parent()
@onready var player_anim: AnimatedSprite2D = get_parent().get_node("AnimatedSprite2D")
@onready var anchorTimer = $AnchorTimer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	tether_line.visible = false
	anchor.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("anchor"):
			
		if not anchor_spawned and player.is_on_floor():
			if not anchorTimer.is_stopped():
				return
				
			spawn_anchor(delta)
			anchorTimer.start()
		elif anchor_spawned:
			start_teleport()
			player_anim.rotate_player()
			teleport_sound.play()
	
	var space_state = get_world_2d().direct_space_state
	var query = PhysicsRayQueryParameters2D.create(player.global_position, target_position)
	query.exclude = [player.get_rid()] # Prevent hitting the player itself

	var result = space_state.intersect_ray(query)
	if result:
		# Stop at the wall instead of going through it
		target_position = result.position
	
	# lerp the anchor towards mouse direction
	if anchor_spawned:
		anchor.global_position = anchor.global_position.lerp(target_position, follow_speed * delta)
		
	update_tether()
	
	
func update_tether():
	if anchor_spawned:
		tether_line.visible = true
		tether_line.clear_points()
		tether_line.add_point(anchor.global_position)
		tether_line.add_point(player.global_position)
	else: 
		tether_line.visible = false
		tether_line.clear_points()
			
func spawn_anchor(delta: float):
	anchor.global_position = player.global_position
	anchor_spawned = true
	anchor.visible = true
	
	# get direction to mouse position
	var direction = player.global_position.direction_to(get_global_mouse_position())
	
	# get the distance of the anchor to the player
	var magnitude = player.global_position.distance_to(get_global_mouse_position()) * 0.75
	
	# get the target position from the magnitude
	target_position = player.global_position + (direction * 100)
	
	
func start_teleport() -> void:
	remove_anchor()
	var move_dir := Vector2.ZERO
	
	if player.velocity.length_squared() > 1.0:
		move_dir = player.velocity.normalized()
	else:
		player.velocity = Vector2.ZERO
		move_dir = Vector2.ZERO
	
	player.global_position = anchor.global_position

	#var boosted_speed = clamp(player.velocity.length() * 2, 500, 1500)
	var boosted_speed = 1200
	player.velocity = move_dir * boosted_speed
	
	#player.velocity.y = -1300 if move_dir.x != 0 and move_dir.y != 0 else -1000 
	player.velocity.y = -1000 if move_dir != Vector2.ZERO else 0
	lock_movement()
	
func remove_anchor() -> void:
	anchor_spawned = false
	anchor.visible = false
	tether_line.visible = false
		
func lock_movement():
	player.can_move = false
	await get_tree().create_timer(0.3).timeout
	player.can_move = true

	
	
