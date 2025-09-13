extends Node2D

#Vamos a crear constantes para filas y columnas ya que estas no varian
const FILASDIF = 13 #Horizontales
const COLUMNASDIF = 15 #Verticales
const FILASMED = 8 #Horizontales
const COLUMNASMED = 9 #Verticales
const FILASFAC = 5 #Horizontales
const COLUMNASFAC = 5 #Verticales
var dificultad
@onready var life: CanvasLayer = $"HUD Minijuegos"

#Creamos la matriz fija, que tenga la misma cantidad de filas y columnas para que cuando se imprima no se desfigure
const MATRIZDIF = [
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

const MATRIZMED = [
	[4, 36, 24, 99, 26, 10, 42, 93, 28],
	[24, 6, 2, 7, 56, 47, 89, 52, 42],
	[12, 41, 20, 62, 61, 84, 94, 23, 92],
	[46, 3, 68, 12, 70, 88, 66, 67, 10],
	[8, 86, 7, 25, 99, 40, 23, 15, 55],
	[16, 21, 64, 37, 46, 79, 18, 24, 1],
	[98, 58, 24, 78, 59, 33, 34, 62, 26],
	[20, 12, 46, 45, 54, 98, 74, 82, 95]
]

const MATRIZFAC = [
	[4, 36, 24, 99, 26],
	[6, 39, 9, 6, 56],
	[12, 62, 20, 41, 94],
	[14, 68, 3, 12, 70],
	[8, 41, 7, 13, 99]
]

#Creamos las variables de los nodos con los que vamos a trabajar
@onready var grid: GridContainer = $BAT/GridContainer
@onready var check_button: Button = $BAT/Check
@onready var camera: Camera2D = $Camera2D
@onready var finish: Timer = $Puntaje/Finish
@onready var mercy: Timer = $Mercy


# Guardamos los botones que se crean junto a su numero
var botones = [] #Es un diccionario

func _ready(): 
#Cuando inicia el juego vamos a posicionar la camara en las instrucciones
	GameManager.menu_scene = "res://Assets/Scenes/world.tscn"
	camera.position.x = -1985
	camera.position.y = -6
	
func _on_entendido_pressed() -> void: #Despues de las instrucciones esta el boton de entendido
#Movemos la camara al puzzle cuando le damos al boton de entendido
	camera.position.x = -1172
	camera.position.y = 1658

#Funcion crear celda para los botones
func crear_celdas():
	var font = FontFile.new()
	font = load("res://Assets/Sprites/brackeys_platformer_assets/fonts/PixelOperator8-Bold.ttf")
	
	if dificultad == "3":
		for fila in MATRIZDIF: #Por cada fila en la matriz de numeros
			for numero in fila: #Y por cada numero en la fila creamos
				var boton = Button.new() #Un nuevo boton
				boton.text = str(numero) #Le vamos a dar de texto al boton el numero que se le asigna en la matriz
				boton.toggle_mode = true  #Hacemos un toggle para que el usuario pueda de/seleccionar un boton
				
				boton.add_theme_font_override("font", font)
				boton.add_theme_font_size_override("font_size", 24) # tamaño en px
				
				grid.add_child(boton) #Agregamos el boton al grid
				#Cuando el boton esta presionado
				boton.toggled.connect(func(pressed: bool):
					if pressed:
						boton.modulate = Color(0.4, 0.4, 0.4) #Le asignamos un color que sea visible
					else:
						boton.modulate = Color(1, 1, 1) #Es blanco al no estar presionado
				)
				botones.append({"boton": boton, "numero": numero}) #Agregamos el boton al diccionario de botones
	elif dificultad =="2":
		for fila in MATRIZMED: #Por cada fila en la matriz de numeros
			for numero in fila: #Y por cada numero en la fila creamos
				var boton = Button.new() #Un nuevo boton
				boton.text = str(numero) #Le vamos a dar de texto al boton el numero que se le asigna en la matriz
				boton.toggle_mode = true  #Hacemos un toggle para que el usuario pueda de/seleccionar un boton
				
				boton.add_theme_font_override("font", font)
				boton.add_theme_font_size_override("font_size", 24) # tamaño en px
				
				grid.add_child(boton) #Agregamos el boton al grid
				#Cuando el boton esta presionado
				boton.toggled.connect(func(pressed: bool):
					if pressed:
						boton.modulate = Color(0.4, 0.4, 0.4) #Le asignamos un color que sea visible
					else:
						boton.modulate = Color(1, 1, 1) #Es blanco al no estar presionado
				)
				botones.append({"boton": boton, "numero": numero}) #Agregamos el boton al diccionario de botones
	else:
		for fila in MATRIZFAC: #Por cada fila en la matriz de numeros
			for numero in fila: #Y por cada numero en la fila creamos
				var boton = Button.new() #Un nuevo boton
				boton.text = str(numero) #Le vamos a dar de texto al boton el numero que se le asigna en la matriz
				boton.toggle_mode = true  #Hacemos un toggle para que el usuario pueda de/seleccionar un boton
				
				boton.add_theme_font_override("font", font)
				boton.add_theme_font_size_override("font_size", 36) # tamaño en px
				
				grid.add_child(boton) #Agregamos el boton al grid
				#Cuando el boton esta presionado
				boton.toggled.connect(func(pressed: bool):
					if pressed:
						boton.modulate = Color(0.4, 0.4, 0.4) #Le asignamos un color que sea visible
					else:
						boton.modulate = Color(1, 1, 1) #Es blanco al no estar presionado
				)
				botones.append({"boton": boton, "numero": numero}) #Agregamos el boton al diccionario de botones
				
func _on_check_pressed(): #Si se presiona el boton de check
	var gano = true  #Asumimos que gana, hasta encontrar un error

	for item in botones: #Recorremos la lista de botones a ver cuales estan seleccionados
		var boton = item["boton"]
		var numero = item["numero"]
		var seleccionado = boton.button_pressed

		if es_primo(numero) and seleccionado: #Si es un numero primo y esta seleccionado
			boton.modulate = Color(0, 1, 0)  #Pintamos el boton de verde
			
		elif not es_primo(numero) and seleccionado: #Si no es un numero primo y esta seleccionado
			boton.modulate = Color(1, 0, 0)  #Pintamos el boton de rojo
			Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
			mercy.start()
			gano = false  # error → pierde
			
		elif es_primo(numero) and not seleccionado: #Si es un numero primo y no esta seleccionado
			boton.modulate = Color(1, 1, 0)  #Pintamos el boton de amarillo
			Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
			mercy.start()
			gano = false  #Si faltó marcar tambien pierde
		else:
			boton.modulate = Color(1, 1, 1)  #Si no es primo y no se marca, el boton se mantiene normal

	if gano == false:
		life.take_damage()


	if life.health <= 0 && gano == false:
		camera.position.x = 2620
		camera.position.y = 120
		finish.start()
	elif life.health > 0 && gano == true:
		var tween = get_tree().create_tween() #Inicilizamos una animacion para mostrar el puntaje
		tween.tween_property(camera, "position:x", 1146, 2.0) #Posicion del puntaje
		GameManager.add_score() #Añadimos 500 puntos
		GameManager.add_score() #Añadimos 500 puntos
		finish.start() #Iniciamos el temporizador para acabara el juego


func es_primo(n: int) -> bool: #Funcion para revisar si un numero es primo o no
	if n < 2: #Es menor que dos?
		return false #No es primo
	if n == 2: #Es igual a dos?
		return true #Si es primo
	if n % 2 == 0: #Pares mayores de 2
		return false #No es primo
	var i = 3 #Creamos una variable n que es el divisor candidato, iniciamos por 3 ya que ya descartamos 2 y numeros menores
	while i * i <= n: #Creamos un bucle para cuando i es menor que la raiz cuadrada de n
		if n % i == 0: #Comprobamos si n es divisible por i y es exacto
			return false #Si es exacto no es un numero primo
		i += 2 #Hacemos el salto de 2 para evitar los numeros pares
	return true #Si no da un numero exacto es un numero primo

func _on_finish_timeout() -> void: #Cuando el temporizador acaba
	get_tree().change_scene_to_file("res://Assets/Scenes/world.tscn") #Cambiamos de escena


func _on_mercy_timeout() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	# Resetear los botones incorrectos y olvidados
	for item in botones:
		var boton = item["boton"]
		if boton.modulate == Color(1, 0, 0) or boton.modulate == Color(1, 1, 0):
			boton.modulate = Color(1, 1, 1)  # Vuelve a blanco
			boton.button_pressed = false     # Lo desmarcamos también

func _on_easy_pressed() -> void:
	dificultad = "1"
	grid.columns = COLUMNASFAC #Definimos la cantidad de columnas del grid
	crear_celdas() #Creamos los botones
	camera.position.x = 0
	camera.position.y = 32
	
func _on_mid_pressed() -> void:
	dificultad = "2"
	grid.columns = COLUMNASMED #Definimos la cantidad de columnas del grid
	crear_celdas() #Creamos los botones
	camera.position.x = 0
	camera.position.y = 32

func _on_hard_pressed() -> void:
	dificultad = "3"
	grid.columns = COLUMNASDIF #Definimos la cantidad de columnas del grid
	crear_celdas() #Creamos los botones
	camera.position.x = 0
	camera.position.y = 32
