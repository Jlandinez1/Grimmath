extends Area2D

#Variable en la que llamamos al game manager
@export var id_moneda: String = "moneda_1"  # cada moneda debe tener un ID único

#Cuando el collider del jugador entra en contacto con el collider de la moneda
func _ready() -> void:
	 # Cuando se crea la moneda, revisa si ya fue recogida
	var cfg = ConfigFile.new()
	if cfg.load("user://savegame.cfg") == OK:
		if cfg.get_value("monedas", id_moneda, false):
			queue_free()  # ya estaba recogida → no aparece
			
func _on_body_entered(body: Node) -> void:
	if body.name == "Player":  # o como se llame tu player
		# Guardar en archivo que ya fue recogida
		GameManager.add_coin()
		var cfg = ConfigFile.new()
		cfg.load("user://savegame.cfg")  # primero carga lo existente
		cfg.set_value("monedas", id_moneda, true)
		cfg.save("user://savegame.cfg")

		queue_free()  # eliminar moneda
