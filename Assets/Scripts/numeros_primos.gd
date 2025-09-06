extends Node2D

const FILAS = 13
const COLUMNAS = 15

# Matriz fija (ejemplo 10x10, puedes llenarla con los números de tu hoja)
const MATRIZ = [
	[4, 36, 24, 99, 26, 10, 42, 93, 64, 76, 33, 25, 38, 88, 26],
	[6, 39, 9, 6, 56, 52, 89, 42, 83, 82, 34, 58, 57, 69, 28],
	[12, 62, 20, 41, 94, 84, 61, 8, 3, 33, 22, 53, 26, 78, 30],
	[14, 68, 3, 12, 70, 88, 11, 47, 17, 15, 76, 98, 83, 66, 32],
	[8, 41, 7, 13, 99, 40, 23, 97, 31, 65, 85, 73, 43, 71, 33],
	[16, 5, 19, 37, 2, 79, 53, 59, 89, 61, 29, 67, 31, 71, 34],
	[98, 11, 41, 17, 59, 79, 19, 67, 2, 47, 5, 61, 43, 3, 21],
	[20, 37, 7, 29, 23, 97, 73, 89, 83, 53, 13, 43, 71, 53, 36],
	[9, 97, 41, 47, 30, 2, 79, 73, 3, 89, 16, 19, 59, 23, 38],
	[22, 49, 37, 45, 4, 91, 7, 83, 29, 96, 28, 10, 11, 32, 39],
	[35, 50, 31, 60, 35, 55, 24, 67, 27, 44, 54, 38, 17, 39, 18],
	[25, 87, 93, 5, 64, 18, 92, 61, 80, 75, 63, 13, 77, 90, 42],
	[27, 48, 85, 36, 25, 81, 72, 45, 9, 21, 51, 74, 14, 95, 44]
]
@onready var grid: GridContainer = $BAT/GridContainer
@onready var check_button: Button = $BAT/Check
@onready var camera: Camera2D = $Camera2D
@onready var finish: Timer = $Puntaje/Finish


# Guardamos los botones en una lista
var botones = []

func _ready():
	camera.position.x = -1985
	camera.position.y = -6
	grid.columns = COLUMNAS
	crear_celdas()
	check_button.connect("pressed", Callable(self, "_on_check_pressed"))
	
func _on_entendido_pressed() -> void:
	camera.position.x = 0
	camera.position.y = 32


func crear_celdas():
	for fila in MATRIZ:
		for numero in fila:
			var boton = Button.new()
			boton.text = str(numero)
			boton.toggle_mode = true  # permite ON/OFF
			grid.add_child(boton)
			
			boton.toggled.connect(func(pressed: bool):
				if pressed:
					boton.modulate = Color(0.6, 0.6, 0.6) # más oscuro al presionar
				else:
					boton.modulate = Color(1, 1, 1) # normal al soltar
			)
			
			botones.append({"boton": boton, "numero": numero})

func _on_check_pressed():
	var gano = true  # asumimos que gana, hasta encontrar un error

	for item in botones:
		var boton = item["boton"]
		var numero = item["numero"]
		var seleccionado = boton.button_pressed

		if es_primo(numero) and seleccionado:
			boton.modulate = Color(0, 1, 0)  # Verde si acertó
			
		elif not es_primo(numero) and seleccionado:
			boton.modulate = Color(1, 0, 0)  # Rojo si se equivocó
			gano = false  # error → pierde
		elif es_primo(numero) and not seleccionado:
			boton.modulate = Color(1, 1, 0)  # Amarillo si olvidó marcar
			gano = false  # faltó marcar → pierde
		else:
			boton.modulate = Color(1, 1, 1)  # Blanco normal

	# Al final, si no hubo errores ni olvidos
	if gano:
		var tween = get_tree().create_tween() #Inicilizamos una animacion para mover al raton a la ronda 3 
		tween.tween_property(camera, "position:x", 1146, 2.0)
		finish.start()

func es_primo(n: int) -> bool:
	if n < 2:
		return false
	if n == 2:
		return true
	if n % 2 == 0:
		return false
	var i = 3
	while i * i <= n:
		if n % i == 0:
			return false
		i += 2
	return true

func _on_finish_timeout() -> void:
	get_tree().change_scene_to_file("res://Assets/Scenes/world.tscn")
	GameManager.add_score()
