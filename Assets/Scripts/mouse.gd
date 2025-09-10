extends CharacterBody2D
#Variables
@onready var mouse: Sprite2D = $Mouse

#Funcion de fisicas
func _physics_process(delta: float) -> void:
	# Añadir gravedad
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	move_and_slide() #Mueve el cuerpo segun velocidad, resuelve colisiones y actualiza is_on_floor()
