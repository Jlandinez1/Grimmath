extends Area2D

@export var id_moneda: String = "moneda_1"

func _ready() -> void:
	# Revisar si esta moneda ya fue recogida
	var cfg = ConfigFile.new()
	if cfg.load("user://savegame.cfg") == OK:
		if cfg.get_value("monedas", id_moneda, false):
			queue_free()  # ya recogida → no aparece

func _on_body_entered(body: Node) -> void:
	if body.name == "Player":
		# Avisar al GameManager
		GameManager.add_coin()
		
		# Guardar que esta moneda ya fue recogida
		var cfg = ConfigFile.new()
		cfg.load("user://savegame.cfg")
		cfg.set_value("monedas", id_moneda, true)
		cfg.save("user://savegame.cfg")

		queue_free()
