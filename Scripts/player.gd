extends CharacterBody2D

@export var SPEED = 800.0
@export var JUMP_VELOCITY = -700.0
@export var direction = 0
@export var gravity = 2500.0
@export var DASH_DISTANCE = 200
@export var DASH_SPEED = 2200
@export var DASH_DURATION = 0.1
var dash_direction = 0.0
var can_move: bool = true
var can_fall: bool = true
var can_dash: bool = true
var is_dashing: bool = false
var elapsed = 0
#var jumps = 2

#const momentum_multiplier = 3.0
#const min_launch_speed = 450.0
#const max_launch_speed = 1200.0

var anchor_spawned: bool = false

@onready var anim = $AnimatedSprite2D
@onready var jump_sound: AudioStreamPlayer2D = $JumpSound
@onready var dash_sound: AudioStreamPlayer2D = $DashSound
@onready var anchor_script = $Teleport
@onready var dashTimer = $DashTimer

	
func _ready() -> void:
	respawn()
	

func _process(delta: float) -> void:
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		if collision.get_collider().is_in_group("obstacles"):
			respawn()
			

func _physics_process(delta: float) -> void:
			
	# Add the gravity.
	if not is_on_floor() and can_fall:
		velocity += get_gravity() * delta

	# Handles Jumping
	if Input.is_action_just_pressed("jump"):
		if is_on_floor():
			velocity.y = JUMP_VELOCITY
			jump_sound.play()
	
	# Handles respawning
	if Input.is_action_just_pressed("respawn"):
		respawn()
	
	# Handles Movement Input
	if can_move:
		direction = Input.get_axis("left", "right")
		
		if direction:
			anim.scale.x = 3 if direction > 0 else -3
			velocity.x = direction * SPEED
		else:
			var friction = 0.3 if is_on_floor() else 0.05
			velocity.x = lerp(velocity.x, 0.0, friction)
		
		#velocity.x = move_toward(velocity.x, 0, SPEED)
	else:
		direction = 0
		
	if Input.is_action_just_pressed("dash") and not is_dashing and not is_on_floor():
		if (not dashTimer.is_stopped()):
			return
		dash()
		dashTimer.start()	
		
	if (is_dashing):
		can_move = false
		can_move = false
	else:
		can_move = true
		can_move = true

	move_and_slide()
	update_animation()
	
func dash() -> void :
	if anim.scale.x < 0:
		dash_direction = -1
	elif anim.scale.x > 0:
		dash_direction = 1
	else:
		return
		
	is_dashing = true
	velocity = Vector2.ZERO
	velocity.x = dash_direction * DASH_SPEED
	dash_sound.play()
	await get_tree().create_timer(DASH_DURATION).timeout
	velocity.x = 0
	await get_tree().create_timer(0.2).timeout
	is_dashing = false

func update_animation():
	if direction != 0:
		anim.play("walk")
	else:
		anim.play("default")
	
func respawn() -> void:
	if GameManager.has_checkpoint:
		global_position = GameManager.last_checkpoint_pos
	else:
		if GameManager.level == 1:
			global_position = GameManager.level1_spawn
		else:
			global_position = GameManager.level2_spawn
		
	velocity = Vector2.ZERO
	anchor_script.remove_anchor()
