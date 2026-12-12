extends CharacterBody2D

# set movement spd and jump height
const SPEED = 130.0
const JUMP_VELOCITY = -300.0

# reference nodes
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# jump on player input
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# move left/right on player input
	var direction := Input.get_axis("move_left", "move_right")
	
	#Flip sprite
	if (direction > 0): # facing left
		animated_sprite.flip_h = false
	elif (direction < 0): # facing right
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
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
