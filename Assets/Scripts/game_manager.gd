extends Node

# Inicializamos las variables para el puntaje y las monedas
var score: int = 0
var coins: int = 0
var monedas_recogidas: Dictionary = {}   # guarda qué monedas ya fueron recogidas
var cfg = ConfigFile.new() # Inicializando el archivo de guardado
var config_file_path: String = "user://config.cfg"
var menu_scene := "res://Assets/Scenes/menu.tscn"

signal coins_actualizada(coins_actual: int) # Señal de monedas para HUD
signal score_actualizado(score_actual: int)

func _ready():
	_cargar_progreso()
	coins_actualizada.emit(coins)
	score_actualizado.emit(score)

	if es_primera_vez():
		instalar_ollama()
		instalar_modelo("llama2")
		marcar_como_instalado()

# --------------------------
# Monedas y puntaje
# --------------------------

func add_coin(id_moneda: String): 
	if monedas_recogidas.get(id_moneda, false):
		return
	coins += 1
	monedas_recogidas[id_moneda] = true
	coins_actualizada.emit(coins)
	_guardar_progreso()

func add_score():
	score += 500
	score_actualizado.emit(score)
	# Si el puntaje es múltiplo de 5000, dar una moneda extra
	if score % 5000 == 0:
		var id_moneda = "bonus_" + str(score)  # ID único basado en el puntaje
		add_coin(id_moneda)
	_guardar_progreso()

var niveles_desbloqueados: Dictionary = {} # <-- Nuevo diccionario para guardar qué niveles están desbloqueados

# --------------------------
# Guardado / Carga
# --------------------------

func _guardar_progreso():
	cfg.set_value("progreso", "coins", coins)
	cfg.set_value("progreso", "score", score)
	cfg.set_value("monedas", "recogidas", monedas_recogidas)
	cfg.set_value("niveles", "desbloqueados", niveles_desbloqueados) # Guardamos niveles desbloqueados
	cfg.save("user://savegame.cfg")

func _cargar_progreso():
	if cfg.load("user://savegame.cfg") == OK:
		coins = cfg.get_value("progreso", "coins", 0)
		score = cfg.get_value("progreso", "score", 0)
		monedas_recogidas = cfg.get_value("monedas", "recogidas", {})
		niveles_desbloqueados = cfg.get_value("niveles", "desbloqueados", {})
		
func nuevo_juego():
	# Resetear variables en memoria
	score = 0
	coins = 0
	monedas_recogidas.clear()
	niveles_desbloqueados.clear()

	# Eliminar archivo de guardado si existe
	if FileAccess.file_exists("user://savegame.cfg"):
		DirAccess.remove_absolute(ProjectSettings.globalize_path("user://savegame.cfg"))

	# Guardar el progreso limpio
	_guardar_progreso()

	# Emitir señales para que el HUD se actualice
	coins_actualizada.emit(coins)
	score_actualizado.emit(score)


# --------------------------
# Niveles
# --------------------------

func desbloquear_nivel(nombre: String, costo: int) -> bool:
	if niveles_desbloqueados.get(nombre, false):
		return true # Ya estaba desbloqueado
	if coins >= costo:
		coins -= costo
		niveles_desbloqueados[nombre] = true
		coins_actualizada.emit(coins)
		_guardar_progreso()
		return true
	return false

func nivel_esta_desbloqueado(nombre: String) -> bool:
	return niveles_desbloqueados.get(nombre, false)

# --------------------------
# Instalación Ollama
# --------------------------

func es_primera_vez() -> bool:
	var file = FileAccess.open(config_file_path, FileAccess.READ)
	if file == null:
		return true
	return false

func marcar_como_instalado():
	var file = FileAccess.open(config_file_path, FileAccess.WRITE)
	file.store_line("instalado=true")
	file.close()

func instalar_ollama():
	if OS.get_name() == "Windows":
		OS.create_process("cmd", ["/c", "winget install Ollama.Ollama"])
	elif OS.get_name() == "Linux":
		OS.create_process("bash", ["-c", "curl -fsSL https://ollama.com/install.sh | sh"])
	elif OS.get_name() == "macOS":
		OS.create_process("bash", ["-c", "curl -fsSL https://ollama.com/download/Ollama-darwin.zip"])

func instalar_modelo(modelo: String):
	OS.execute("ollama", ["pull", modelo], [], true)
