extends Control

#Variables de la parte grafica
@onready var label_status: Label = $Label
@onready var loading: AnimatedSprite2D = $Loading
@onready var finished: Timer = $finished

#Variables de control
var modelo = "llama2" #Nombre del modelo que vamos a usar
var check_timer: float = 0.0 #Acumulador de tiempo para hacer comprobaciones periódicas
var listo: bool = false  #Bandera que indica si el modelo ya está "listo".

func _ready():
	label_status.text = "Descargando recursos" #Actualiza el Label para informar que se estan descargando recursos

	#Esto es equivalente a ejecutar: `ollama pull llama2` en la terminal
	OS.create_process("ollama", ["pull", modelo]) #inicia el proceso y NO bloquea el juego

	# Activa el procesamiento por frame para que _process(delta) se ejecute.
	set_process(true)

func _process(delta):
	# Se llama cada frame; 'delta' es el tiempo en segundos desde el último frame.
	check_timer += delta                             # Acumula tiempo para comprobar cada X segundos.

	# Si todavía no está listo, reproducimos la animación LOADING.
	# Usamos loading.is_playing() para no reiniciar la animación en cada frame.
	if not listo:
		if not loading.is_playing():
			loading.play("LOADING")                  # Reproduce la animación "LOADING".
		label_status.text = "Verificando recursos..."# Mensaje que indica que estamos comprobando el estado.

	# Cada 5 segundos (aprox.) hacemos la verificación real.
	# Evitamos hacer "ollama list" en cada frame para no sobrecargar el sistema.
	if check_timer > 5.0 and not listo:
		check_timer = 0                              # Reiniciamos el temporizador de comprobación.
		if modelo_existe(modelo):                    # Llamamos a la función que verifica si el modelo está presente y no descargándose.
			listo = true                             # Marcamos como listo para no repetir esta sección.
			loading.play("DONE")                     # Reproducimos la animación de finalización (asegúrate que exista).
			label_status.text = "Recursos listos ✅" # Mensaje de confirmación.
			finished.start()                         # Iniciamos el Timer 'finished' para esperar un momento antes de cambiar de escena.

func modelo_existe(nombre: String) -> bool:
	# Esta función pregunta a Ollama qué modelos conoce y busca el nombre.
	# Devuelve true solo si el modelo aparece y NO está en estado "downloading".
	var output: Array = []                           # Array donde OS.execute almacenará las líneas de salida.
	# Ejecuta `ollama list` y captura su salida en 'output'.
	# Nota: OS.execute bloquea hasta que el comando termine, pero `ollama list` es rápido (no debe congelar).
	# result == 0 indica que el comando se ejecutó correctamente.
	var result = OS.execute("ollama", ["list"], output, true)

	if result == 0:
		# Recorremos cada línea de la salida para buscar el nombre del modelo.
		for line in output:
			# Si la línea contiene el nombre y NO contiene "downloading", lo consideramos listo.
			# Ejemplos:
			#   "llama2   4.7GB   downloading (35%)" -> contiene "downloading" => NO listo
			#   "llama2   4.7GB   ready" -> no contiene "downloading" => listo
			if nombre in line and not "downloading" in line:
				return true
	# Si no encontramos el modelo en estado listo, devolvemos false.
	return false

func _on_finished_timeout() -> void:
	# Callback conectado a 'finished.timeout' (se ejecuta cuando el Timer termina su cuenta).
	# Cambia la escena al menú principal. Asegúrate que la ruta exista.
	get_tree().change_scene_to_file("res://Assets/Scenes/menu.tscn")
