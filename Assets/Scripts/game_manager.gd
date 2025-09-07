extends Node

var score: int = 0
var coins: int = 0
var monedas_recogidas: Dictionary = {}   # guarda qué monedas ya fueron recogidas

signal coins_actualizada(coins_actual:int)

func _ready():
	_cargar_progreso()
	coins_actualizada.emit(coins)  # para actualizar HUD al iniciar

# Se llama desde la moneda
func add_coin(id_moneda: String):
	# si ya estaba recogida, no sumar de nuevo
	if monedas_recogidas.get(id_moneda, false):
		return
	
	coins += 1
	monedas_recogidas[id_moneda] = true
	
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
	cfg.set_value("monedas", "recogidas", monedas_recogidas)
	cfg.save("user://savegame.cfg")

func _cargar_progreso():
	var cfg = ConfigFile.new()
	if cfg.load("user://savegame.cfg") == OK:
		coins = cfg.get_value("progreso", "coins", 0)
		score = cfg.get_value("progreso", "score", 0)
		monedas_recogidas = cfg.get_value("monedas", "recogidas", {})
