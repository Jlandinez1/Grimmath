extends Area2D

@export var id_moneda: String = "moneda_1"

func _ready() -> void:
	#Si la moneda ya está en el registro de GameManager, la elimina
	if GameManager.monedas_recogidas.get(id_moneda, false): #La buscamos por el id
		queue_free() #La elimina de escena

func _on_body_entered(body: Node) -> void:
	if body.name == "Player":  #Si el cuerpo que entra a la moneda es el jugador
		GameManager.add_coin(id_moneda) #Llamamos al game manager para añadir una moneda
		queue_free() #La eliminamos de escena
