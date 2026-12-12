extends CharacterBody2D

# set constants for movement
const SPEED = 130.0 # start at this speed
const ACCELERATION = 300.0 # accelerate to this speed
const FRICTION = 800.0 # slow player down
const JUMP_VELOCITY = -300.0 # jump speed

# set player health
@export var max_health: int = 3
@onready var player_health: int = max_health

# reference nodes
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var sfx_jump: AudioStreamPlayer = $sfx_jump
@onready var sfx_dmg: AudioStreamPlayer = $sfx_dmg

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# jump on player input
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		sfx_jump.play() # play sound effect

	# move left/right on player input
	var direction := Input.get_axis("move_left", "move_right")
	
	#Flip sprite
	if (direction > 0): # facing right
		animated_sprite.flip_h = false
	elif (direction < 0): # facing left
		animated_sprite.flip_h = true
		
	# Apply animations
	if is_on_floor(): # if on ground
		if direction == 0: # if standing still
			animated_sprite.play("idle")
		else:
			animated_sprite.play("run")
	else: # if in air
		animated_sprite.play("jump")
	
	# Apply movement
	if direction:
		velocity.x = move_toward(velocity.x, direction * SPEED, ACCELERATION * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, FRICTION * delta)

	move_and_slide()
