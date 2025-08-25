extends Area2D

#Variable en la que llamamos al game manager
@onready var game_manager: Node = $"../GameManager"

#Cuando el collider del jugador entra en contacto con el collider de la moneda
func _on_body_entered(body):
	game_manager.add_coin() #Llamamos una funcion del game manager en la que aumentamos las monedas
	queue_free() #Elimina la moneda del mapa
