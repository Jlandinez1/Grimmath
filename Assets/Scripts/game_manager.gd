extends Node

var score = 0
var coins = 0

signal coins_actualizada(coins_actual:int)

func _ready():
	# Al iniciar, cargar progreso
	_cargar_progreso()
	coins_actualizada.emit(coins)  # para actualizar HUD

func add_coin():
	coins += 1
	coins_actualizada.emit(coins)
	print("Monedas:", coins)
	_guardar_progreso()

func add_score():
	score += 500
	print("Score:", score)
	_guardar_progreso()

# --------------------------
# Guardado / Carga
# --------------------------
func _guardar_progreso():
	var cfg = ConfigFile.new()
	cfg.set_value("progreso", "coins", coins)
	cfg.set_value("progreso", "score", score)
	cfg.save("user://savegame.cfg")

func _cargar_progreso():
	var cfg = ConfigFile.new()
	if cfg.load("user://savegame.cfg") == OK:
		coins = cfg.get_value("progreso", "coins", 0)
		score = cfg.get_value("progreso", "score", 0)
