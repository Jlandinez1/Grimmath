extends Node2D

#Variables Globales del minijuego de fracciones
var ratones = randi_range(2, 8) #Se le asigna un numero aleatorio Entre 2 y 8 ratones
var ratones2 = (randi_range(2, 8) * 2) #Se le asigna un numero aleatorio Entre 4 y 16 ratones
var ratones3 = (randi_range(2, 8) * 2) #Se le asigna un numero aleatorio Entre 4 y 16 ratones
@onready var camera: Camera2D = $"Puzzle 1/Mouse/Camera2D"
@onready var queso: Sprite2D = $"Puzzle 1/Queso"
@onready var game_manager: Node = $GameManager
@onready var mouse: AnimatedSprite2D = $"Puzzle 1/Mouse"
@onready var idle: Timer = $Idle
@onready var finish: Timer = $Puntaje/Finish

#Variables puzzle 1.1
@onready var label_1: Label = $"Puzzle 1/Label1"
@onready var line_edit_1: LineEdit = $"Puzzle 1/LineEdit1"
@onready var button_1: Button = $"Puzzle 1/Button1"

#Variables puzzle 1.2
@onready var label_2: Label = $"Puzzle 2/Label2"
@onready var line_edit_2: LineEdit = $"Puzzle 2/LineEdit2"
@onready var button_2: Button = $"Puzzle 2/Button2"

#Variables puzzle 1.3
@onready var label_3: Label = $"Puzzle 3/Label3"
@onready var line_edit_3: LineEdit = $"Puzzle 3/LineEdit3"
@onready var button_3: Button = $"Puzzle 3/Button3"

#Puzzle
func _ready():
#Cuando inicia da las instrucciones entonces la camara aparece en otra posicion
	camera.position.x = -213.5
	camera.position.y = -7.0
#Se le da una posicion al raton al inicio
	mouse.position.x = -259
	mouse.position.y = 3

func _on_iniciar_pressed() -> void:
	iniciar_nivel() #LLama el metodo iniar_nivel

func iniciar_nivel(): #Inicio de nivel
#Puzzle 1
	#Nos da el label donde esta la operacion a hacer
	#Cuando decimos %d le estamos asignando "ratones"
	label_1.text = "Hay %d ratones. ¿Qué fracción de queso le toca a cada uno?" % ratones
	line_edit_1.text = ""  #Limpia la entrada
	button_1.text = "Enviar Respuesta" #Hacemos que el boton diga Enviar Respuesta
	mouse.play("idle") #Le damos al raton la animacion de reposo
#Posicion de la camara
	camera.position.x = 126.0 
	camera.position.y = -6.5
#Posicion del raton
	mouse.position.x = -259
	mouse.position.y = 3
#Posicion del queso
	queso.position.x = -21
	queso.position.y = -2


#Puzzle 2
	#Nos da el label donde esta la operacion a hacer
	#Cuando decimos %d le estamos asignando "ratones"
	label_2.text = "Hay %d ratones. ¿Qué fracción de queso le toca a
	cada uno si cada uno recibe 2 trozos?" % ratones2
	line_edit_2.text = ""  #Limpia la entrada
	button_2.text = "Enviar Respuesta" #Hacemos que el boton diga Enviar Respuesta

#Puzzle 3
	#Nos da el label donde esta la operacion a hacer
	#Cuando decimos %d le estamos asignando "ratones"
	label_3.text = "Hay %d ratones. ¿Qué fracción de queso *SIMPLIFICADA* le toca a
	cada uno si cada uno recibe 2 trozos?" % ratones2
	line_edit_3.text = ""  # limpia la entrada
	button_3.text = "Enviar Respuesta" #Hacemos que el boton diga Enviar Respuesta

func _on_timer_timeout(): #Timer
	mouse.play("idle") #Cuando acaba el timer el raton inicia la animacion de reposo

func _on_finish_timeout():
	get_tree().change_scene_to_file("res://Assets/Scenes/world.tscn")

#Puzzle 1.1
func _on_button_pressed(): #Boton de la primera ronda
#Asignamos a respuesta lo que el jugador escribió en el cuadro de texto eliminando espacios del inicio o final.
	var respuesta = line_edit_1.text.strip_edges() 
	var fraccion_correcta = "1/%d" % ratones #Asignamos el resultado de la operacion
	
	if button_1.text == "Reintentar": #Cuando el texto del boton sea reintentar
		get_tree().reload_current_scene() #Recarga la escena
		return
		
	if button_1.text == "Siguiente Ronda": #Cuando el texto del boton sea Siguiente ronda
		#Cambia la posicion del queso al recuadro de la segunda ronda
		queso.position.x = 775
		queso.position.y = -2
		mouse.play("walk") #El raton inicia su animacion de caminar
		var tween = get_tree().create_tween() #Inicializamos un tween que es como una animacion
		#Lo que hace la animacion es mover al raton a 541 en x por 2 segundos
		tween.tween_property(mouse, "position:x", 541, 2.0)
		idle.start() #Iniciamos el temporizador que dura 2 segundos
		return
	
	if respuesta == fraccion_correcta: #Si la respuesta es correcta
		#Cambia el texto del label
		label_1.text = "¡Correcto! Cada ratón recibe %s 🐭🧀" % respuesta 
		#Cambia la posicion del queso para que el raton lo coma
		queso.position.x = -219
		queso.position.y = -2
		game_manager.add_score() #Agregamos puntaje con ayuda del game_manager
		mouse.play("eat") #Iniciamos la animacion de comer del raton
		button_1.text = "Siguiente Ronda" #Cambiamos el texto del boton a siguiente ronda
	else: #Si la respuesta es incorrecta
		#Cambiamos el label para mostrar la respuesta correcta
		label_1.text = "Ups... la respuesta era %s" % fraccion_correcta 
		mouse.play("die") #Mostramos la animacion de muere del raton
		button_1.text = "Reintentar" #Cambiamos el texto del boton a Reintentar

#Puzzle 1.2
func _on_button_2_pressed() -> void: #Boton de la segunda Ronda
#Asignamos a respuesta lo que el jugador escribió en el cuadro de texto eliminando espacios del inicio o final.
	var respuesta2 = line_edit_2.text.strip_edges()
	var fraccion_correcta2 = "2/%d" % ratones2 #Asignamos el resultado de la operacion
	
	if button_2.text == "Reintentar": #Cuando el boton dice Reintentar se recarga la escena
		get_tree().reload_current_scene()
		return
		
	if button_2.text == "Siguiente Ronda": #Cuando el boton dice Siguiente ronda
		#Cambia la posicion del queso
		queso.position.x = 2445
		queso.position.y = -2
		mouse.play("walk") #Inicia la animacion de caminar para el rato
		var tween = get_tree().create_tween() #Inicializamos el twenn
		#Iniciamos la animacion de movimiento del raton de 2 segundos que lo manda a la explicacion
		tween.tween_property(mouse, "position:x", 1456, 2.0) 
		idle.start() #Iniciamos el temporizador idle
		return
	
	if respuesta2 == fraccion_correcta2: #Cuando la respuesta que da el usuario es igual a la correcta
		label_2.text = "¡Correcto! Cada ratón recibe %s 🐭🧀" % respuesta2 #Cambia el label
		#Cambia la posicion del queso
		queso.position.x = 586 
		queso.position.y = -2
		mouse.play("eat") #Iniciamos la animacion de comer
		button_2.text = "Siguiente Ronda" #Cambiamos el texto del boton para que diga siguiente ronda
		game_manager.add_score() #Añadimos el puntaje con el game manager
	else: #Si la respuesta del usuario es diferente a la correcta
		label_2.text = "Ups... la respuesta era %s" % fraccion_correcta2 #Cambiamos el texto del label
		mouse.play("die") #Iniciamos la animacion de muerte del raton
		button_2.text = "Reintentar" #Cambiamos el texto del boton para que diga Reintentar

#EXPLICACION
func _on_entendido_pressed() -> void: #Cuando presionamos el boton entendido
	var tween = get_tree().create_tween() #Inicilizamos una animacion para mover al raton a la ronda 3 
	tween.tween_property(mouse, "position:x", 2218, 2.0)  # 2 segundos de duración #Despues de la explicacion

# --- Helpers ---
#Con la funcion simplificar_fraccion recibimos dos variables
func simplificar_fraccion(n: int, d: int) -> String: 
	var g = mcd(n, d) #Calculamos el minimo comun multiplo de ambos numeros
	var numerador = int(n / g) #Divide el numerador por el minimo comun multiplo
	var denominador = int(d / g) #Divide el denominador por el minimo comun multiplo
	return str(numerador) + "/" + str(denominador) #Retorna los numeros en formato "n/d"

func mcd(a: int, b: int) -> int: #Funcion minimo comun multiplo
	while b != 0: 
		var temp = b
		b = a % b
		a = temp
	return a

#Puzzle 1.3
func _on_button_3_pressed() -> void:
#Asignamos a respuesta lo que el jugador escribió en el cuadro de texto eliminando espacios del inicio o final.
	var respuesta3 = line_edit_3.text.strip_edges()

	# calculamos cuántas "ratas" (1 trozo por ratón en este nivel)
	var ratas = int(ratones3) / 2 #Hayamos la cantidad de ratones y la dividimos entre dos
	var fraccion_correcta3 = "1/" + str(ratas) #Asignamos el resultado de la operacion

	if button_3.text == "Reintentar": #Si el boton dice reintentar reinicia el nivel
		get_tree().reload_current_scene()
		return
		
	if button_3.text == "Finalizar": #Si el boton dice finalizar muestra el puntaje
		var tween = get_tree().create_tween() #Inicializamos la animacion
		#Lo mandamos a la explicacion de la simplificacion
		tween.tween_property(mouse, "position:x", 3235, 2.0)  # 2 segundos de duración
		#Cambiamos la posicion de la camara
		camera.position.x = 0
		camera.position.y = 0
		#Iniciamos el temporizador de finish
		finish.start()
		return
	
	# validación formato a/b
	var partes = respuesta3.split("/") #Dividimos partes en un vector para separar numerador y denominador
	#Si no hay dos partes o si algun numero no es valido manda un mensaje de error
	if partes.size() != 2 or not partes[0].is_valid_int() or not partes[1].is_valid_int():
		label_3.text = "Formato inválido. Usa a/b (ej: 1/3)."
		mouse.play("die") #Muestra la animacion de muerte del raton
		button_3.text = "Reintentar" #Cambia el texto del boton para que diga reintentar
		return
	
	var num = partes[0].to_int() #Inicializamos variables para que sea numerador
	var den = partes[1].to_int() #Inicializamos variables para que sea denominador
	if den == 0: #Si el denominador es 0
		label_3.text = "El denominador no puede ser 0." #Cambiamos el labol
		mouse.play("die") #Muestra la animacion de muerte del raton
		button_3.text = "Reintentar" #Cambiamos el texto del boton a reintentar
		return
	
	# simplificamos ambas fracciones y comparamos
	#Verificamos la opcion correcta para que el numerador sea 1 y el denominador sea el numero de ratones/2
	var correcta = simplificar_fraccion(1, ratas)
	var usuario = simplificar_fraccion(num, den)
	
	if usuario[0] == correcta[0] and usuario[1] == correcta[1]: #Si es correcto
		#Cambiamos el texto del label
		label_3.text = "¡Correcto! Cada ratón recibe " + str(correcta[0]) + "/" + str(correcta[1]) + " 🐭🧀"
		queso.position = Vector2(2251, -2) #Cambiamos la posicion del queso
		mouse.play("eat") #Cambiamos la animacion del raton a comer
		button_3.text = "Finalizar" #El texto del boton cambia a finalizar
		game_manager.add_score() #Añadimos puntaje con ayuda del game manager
	else: #Si la opcion no es correcta
		#Cambiamos la posicion del queso
		label_3.text = "Ups... la respuesta correcta es " + fraccion_correcta3
		mouse.play("die") #Cambiamos la animacion del raton a morir
		button_3.text = "Reintentar" #El texto del boton cambia a Reintentar
