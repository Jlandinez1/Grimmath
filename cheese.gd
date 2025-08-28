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

func iniciar_nivel():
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

func _on_timer_timeout(): 
	mouse.play("idle") #Cuando acaba el timer el raton inicia la animacion de reposo

#Puzzle 1.1
func _on_button_pressed():
	#Asignamos a respuesta lo que el jugador escribió en el cuadro de texto eliminando espacios del inicio o final.
	var respuesta = line_edit_1.text.strip_edges() 
	var fraccion_correcta = "1/%d" % ratones #Asignamos el resultado de la operacion
	
	if button_1.text == "Reintentar": #Cuando el texto del boton sea reintentar
		get_tree().reload_current_scene() #Recarga la escena
		return
		
	if button_1.text == "Siguiente Ronda":
		queso.position.x = 775
		queso.position.y = -2
		mouse.play("walk")
		var tween = get_tree().create_tween()
		tween.tween_property(mouse, "position:x", 541, 2.0)  # 2 segundos de duración
		idle.start()
		#get_tree().change_scene_to_file("res://Assets/Scenes/Puzzle1.2.tscn")
		return
	
	if respuesta == fraccion_correcta:
		label_1.text = "¡Correcto! Cada ratón recibe %s 🐭🧀" % respuesta
		queso.position.x = -219
		queso.position.y = -2
		game_manager.add_score()
		
		mouse.play("eat")
		button_1.text = "Siguiente Ronda"
	else:
		label_1.text = "Ups... la respuesta era %s" % fraccion_correcta
		mouse.play("die")
		button_1.text = "Reintentar"

#Puzzle 1.2
func _on_button_2_pressed() -> void:
	var respuesta2 = line_edit_2.text.strip_edges()
	var fraccion_correcta2 = "2/%d" % ratones2
	
	if button_2.text == "Reintentar":
		get_tree().reload_current_scene()
		return
		
	if button_2.text == "Siguiente Ronda":
		queso.position.x = 2445
		queso.position.y = -2
		mouse.play("walk")
		var tween = get_tree().create_tween()
		#Lo mandamos a la explicacion de la simplificacion
		tween.tween_property(mouse, "position:x", 1456, 2.0)  # 2 segundos de duración
		idle.start()
		#get_tree().change_scene_to_file("res://Assets/Scenes/Puzzle1.2.tscn")
		return
	
	if respuesta2 == fraccion_correcta2:
		label_2.text = "¡Correcto! Cada ratón recibe %s 🐭🧀" % respuesta2
		queso.position.x = 586
		queso.position.y = -2
		mouse.play("eat")
		button_2.text = "Siguiente Ronda"
		game_manager.add_score()

	else:
		label_2.text = "Ups... la respuesta era %s" % fraccion_correcta2
		mouse.play("die")
		button_2.text = "Reintentar"

######EXPLICACION######
#
func _on_entendido_pressed() -> void:
	var tween = get_tree().create_tween()
	tween.tween_property(mouse, "position:x", 2218, 2.0)  # 2 segundos de duración #Despues de la explicacion


# --- Helpers ---
func gcd(a: int, b: int) -> int:
	a = abs(a)
	b = abs(b)
	while b != 0:
		var t = b
		b = a % b
		a = t
	return a

func simplificar_fraccion(n: int, d: int) -> String:
	var g = mcd(n, d)
	var numerador = int(n / g)
	var denominador = int(d / g)
	return str(numerador) + "/" + str(denominador)

func mcd(a: int, b: int) -> int:
	while b != 0:
		var temp = b
		b = a % b
		a = temp
	return a

# --- Puzzle 1.3 ---
func _on_button_3_pressed() -> void:
	var respuesta3 = line_edit_3.text.strip_edges()
	respuesta3 = respuesta3.replace(" ", "")  # quita espacios internos: "1 / 3" -> "1/3"

	# calculamos cuántas "ratas" (1 trozo por ratón en este nivel)
	var ratas = int(ratones3) / 2
	var fraccion_correcta3 = "1/" + str(ratas)

	if button_2.text == "Reintentar":
		get_tree().reload_current_scene()
		return
		
	if button_2.text == "Finalizar":
		get_tree().change_scene_to_file("res://Assets/Scenes/world.tscn")
		return

	# validación formato a/b
	var partes = respuesta3.split("/")
	if partes.size() != 2 or not partes[0].is_valid_int() or not partes[1].is_valid_int():
		label_3.text = "Formato inválido. Usa a/b (ej: 1/3)."
		mouse.play("die")
		button_3.text = "Reintentar"
		return

	var num = partes[0].to_int()
	var den = partes[1].to_int()
	if den == 0:
		label_3.text = "El denominador no puede ser 0."
		mouse.play("die")
		button_3.text = "Reintentar"
		return

	# simplificamos ambas fracciones y comparamos
	var correcta = simplificar_fraccion(1, ratas)  # [1, ratas] reducido
	var usuario = simplificar_fraccion(num, den)

	if usuario[0] == correcta[0] and usuario[1] == correcta[1]:
		label_3.text = "¡Correcto! Cada ratón recibe " + str(correcta[0]) + "/" + str(correcta[1]) + " 🐭🧀"
		queso.position = Vector2(2251, -2)
		mouse.play("eat")
		button_3.text = "Finalizar"
		game_manager.add_score()

	else:
		label_3.text = "Ups... la respuesta correcta es " + fraccion_correcta3
		mouse.play("die")
		button_3.text = "Reintentar"
