extends Node

#Inicializamos las variables para el puntaje y las monedas
var score: int = 0
var coins: int = 0
var monedas_recogidas: Dictionary = {}   # guarda qué monedas ya fueron recogidas
var cfg = ConfigFile.new() #Inicializando el archivo de guardado


signal coins_actualizada(coins_actual:int) #La señal de las monedas para el HUD
signal score_actualizado(score_actual:int)

func _ready():
	_cargar_progreso() #Cargamos el progreso guardado
	coins_actualizada.emit(coins)  # para actualizar HUD al iniciar
	score_actualizado.emit(score)

#Llamamos desde la moneda
func add_coin(id_moneda: String): 
	#Si ya estaba recogida, no se suma de nuevo
	if monedas_recogidas.get(id_moneda, false):
		return
	coins += 1 #Se suma una moneda cuando se recoge
	monedas_recogidas[id_moneda] = true #Guardamos que la moneda se recogio con ayuda del ID
	coins_actualizada.emit(coins) #Emitimos la señal al HUD
	_guardar_progreso() #Guardamos el progreso al archivo

func add_score(): #Puntaje para los minijuegos
	score += 500 #Cada vez que se usa add_score se añaden 500 puntos
	score_actualizado.emit(score)
	_guardar_progreso() #Guardamos el progreso al archivo
	
# --------------------------
# Guardado / Carga
# --------------------------
func _guardar_progreso(): #Funcion para guardar el progreso
#Al guardar el progreso le damos los valores segun sea:
	cfg.set_value("progreso", "coins", coins) #Cantidad monedas para el HUD
	cfg.set_value("progreso", "score", score) #Puntaje
	cfg.set_value("monedas", "recogidas", monedas_recogidas) #Cantidad de monedas con ID
	cfg.save("user://savegame.cfg") #Aca guardamos el archivo

func _cargar_progreso(): #Para cargar el progreso
	if cfg.load("user://savegame.cfg") == OK: #Buscamos el archivo y si no hay errores
		coins = cfg.get_value("progreso", "coins", 0) #Buscamos los valores para el HUD
		score = cfg.get_value("progreso", "score", 0) #El puntaje de los minijuegos
		monedas_recogidas = cfg.get_value("monedas", "recogidas", {}) #Monedas recogidas con ID
