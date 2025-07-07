extends CharacterBody2D


const SPEED = 150.0
const JUMP_VELOCITY = -270.0

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_up") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	#direccion = -1, 0, 1 = izq, nada, dere
	var direction := Input.get_axis("ui_left", "ui_right")
	
	if direction > 0:
		animated_sprite.flip_h = true
	elif direction < 0:
		animated_sprite.flip_h = false
	
	#Aplica animaciones
	if is_on_floor():
		if direction == 0:
			animated_sprite.play("idle")
			animated_sprite.scale.x=1
			animated_sprite.scale.y=1
		else:
			animated_sprite.play("walk")
			animated_sprite.scale.x=1
			animated_sprite.scale.y=1
	else:
		animated_sprite.play("jump")
		animated_sprite.scale.x=2
		animated_sprite.scale.y=2
	
	#Aplica el movimiento
	if direction:
		velocity.x = direction * SPEED
		
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		
	move_and_slide()
