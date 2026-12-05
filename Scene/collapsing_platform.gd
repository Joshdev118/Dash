extends AnimatableBody2D

@export var collapse_delay: float = 0.8   
@export var respawn_delay: float = 3.0   
@export var fall_speed: float = 450.0    
@export var shake_intensity: float = 3.0 

@onready var sprite: Sprite2D = $Sprite2D
@onready var collision_shape: CollisionShape2D = $CollisionShape2D
@onready var detector: Area2D = $PlayerDetector

var initial_position: Vector2
var is_triggered: bool = false
var is_falling: bool = false

func _ready() -> void:
	initial_position = global_position
	detector.body_entered.connect(_on_player_detector_body_entered)

func _physics_process(delta: float) -> void:
	if is_falling:
		# Move platform downward
		global_position.y += fall_speed * delta
	elif is_triggered:
		# Shake the sprite as a visual warning before falling
		sprite.position = Vector2(
			randf_range(-shake_intensity, shake_intensity),
			randf_range(-shake_intensity, shake_intensity)
		)

func _on_player_detector_body_entered(body: Node2D) -> void:
	# Only trigger once when the player steps on it
	if is_triggered or body.name != "Player":
		return
	
	print("detected")
	start_collapse()

func start_collapse() -> void:
	is_triggered = true
	
	await get_tree().create_timer(collapse_delay).timeout
	
	# Stop shaking, disable solid collision so player falls through, and start dropping
	sprite.position = Vector2.ZERO
	is_falling = true
	collision_shape.set_deferred("disabled", true)
	
	# Handle respawning if enabled
	if respawn_delay > 0.0:
		await get_tree().create_timer(respawn_delay).timeout
		reset_platform()
	else:
		# Delete platform after it falls off-screen
		await get_tree().create_timer(2.0).timeout
		queue_free()

func reset_platform() -> void:
	is_triggered = false
	is_falling = false
	global_position = initial_position
	collision_shape.set_deferred("disabled", false)
	
	# Optional fade-in effect on respawn
	sprite.modulate.a = 0.0
	var tween = create_tween()
	tween.tween_property(sprite, "modulate:a", 1.0, 0.3)
