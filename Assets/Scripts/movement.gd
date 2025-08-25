extends CharacterBody2D

#Variables
const SPEED = 150.0 #Velocidad
const JUMP_VELOCITY = -270.0 #Velocidad de salto

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

#Funcion de fisicas
func _physics_process(delta: float) -> void:
	# Añadir gravedad
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Salto
	if Input.is_action_just_pressed("ui_up") and is_on_floor(): #Cuando se presiona la w o el boton up
		velocity.y = JUMP_VELOCITY #velocidad en y es igual a la velocidad de salto

	#direccion = -1, 0, 1 = izq, nada, dere
	var direction := Input.get_axis("ui_left", "ui_right")
	
	#Aca volteamos el sprite segun la direccion a la que vaya
	if direction > 0: #Si la direccion es >0 (1) significa que va a la derecha
		animated_sprite.flip_h = true
	elif direction < 0: #Si la direccion es <0 (-1) significa que va a la derecha
		animated_sprite.flip_h = false
	
	#Aplica animaciones
	if is_on_floor():
#Si el personaje ESTA en el suelo y...
#Si la direccion es 0 significa que el personaje esta quieto por lo que esta en idle
		if direction == 0:
			animated_sprite.play("idle") 
			animated_sprite.scale = Vector2 (1, 1)
#Si la direccion es diferente a 0 significa que el personaje se esta moviendo por lo inicia animacion de caminar
		else:
			animated_sprite.play("walk")
			animated_sprite.scale = Vector2 (1, 1)

	else: #Si el personaje NO ESTA en el suelo esta saltando
		animated_sprite.play("jump")
		animated_sprite.scale = Vector2 (2, 2)
	
	#Aplica el movimiento
	if direction:#Si hay entrada fija el objetivo a speed
		velocity.x = direction * SPEED 
		
	else: #Si no hay entrada frena usando move_toward
		velocity.x = move_toward(velocity.x, 0, SPEED) #Va desde velocity hasta 0 con el delta de speed
		
	move_and_slide() #Mueve el cuerpo segun velocidad, resuelve colisiones y actualiza is_on_floor()
