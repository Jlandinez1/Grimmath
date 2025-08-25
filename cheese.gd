extends Node2D

#Variables Globales del minijuego de fracciones
var ratones : int = 0
var ratones2 : int = 0
var ratones3 : int = 0


#Variables puzzle 1.1
@onready var label_1: Label = $"Puzzle 1/Label1"
@onready var line_edit_1: LineEdit = $"Puzzle 1/LineEdit1"
@onready var button_1: Button = $"Puzzle 1/Button1"
@onready var timer: Timer = $Timer

@onready var queso: Sprite2D = $"Puzzle 1/Queso"
@onready var mouse: AnimatedSprite2D = $"Puzzle 1/Mouse"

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
	iniciar_nivel()

func iniciar_nivel():
	ratones = randi_range(2, 8)  # Entre 2 y 8 ratones
	label_1.text = "Hay %d ratones. ¿Qué fracción de queso le toca a cada uno?" % ratones
	line_edit_1.text = ""  # limpiar entrada
	button_1.text = "Enviar Respuesta"
	mouse.play("idle")
	mouse.position.x = -259
	mouse.position.y = 20
	queso.position.x = -21
	queso.position.y = -2

	ratones2 = randi_range(2, 8) * 2  # Entre 4 y 16 ratones
	mouse.play("idle")
	label_2.text = "Hay %d ratones. ¿Qué fracción de queso le toca a
	cada uno si cada uno recibe 2 trozos?" % ratones2
	line_edit_2.text = ""  # limpiar entrada
	button_2.text = "Enviar Respuesta"
	mouse.play("idle")
	mouse.position.x = -259
	mouse.position.y = 20

#Puzzle 1.1
func _on_button_pressed():
	var respuesta = line_edit_1.text.strip_edges()
	var fraccion_correcta = "1/%d" % ratones
	
	if button_1.text == "Reintentar":
		get_tree().reload_current_scene()
		return
		
	if button_1.text == "Siguiente Ronda":
		queso.position.x = 779
		queso.position.y = -2
		mouse.play("walk")
		var tween = get_tree().create_tween()
		tween.tween_property(mouse, "position:x", 609, 2.0)  # 2 segundos de duración
		#get_tree().change_scene_to_file("res://Assets/Scenes/Puzzle1.2.tscn")
		return
	
	if respuesta == fraccion_correcta:
		label_1.text = "¡Correcto! Cada ratón recibe %s 🐭🧀" % respuesta
		mouse.position.x = -194
		mouse.position.y = 3
		queso.position.x = -153
		queso.position.y = -2
		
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
		queso.position.x = 1641
		queso.position.y = -2
		mouse.play("walk")
		var tween = get_tree().create_tween()
		tween.tween_property(mouse, "position:x", 1473, 2.0)  # 2 segundos de duración
		#get_tree().change_scene_to_file("res://Assets/Scenes/Puzzle1.2.tscn")
		return
	
	if respuesta2 == fraccion_correcta2:
		label_2.text = "¡Correcto! Cada ratón recibe %s 🐭🧀" % respuesta2
		queso.position.x = 647
		queso.position.y = -2
		mouse.play("eat")
		button_2.text = "Siguiente Ronda"
	else:
		label_2.text = "Ups... la respuesta era %s" % fraccion_correcta2
		mouse.play("die")
		button_2.text = "Reintentar"

#Puzzle 1.3
func _on_button_3_pressed() -> void:
	var respuesta3 = line_edit_3.text.strip_edges()
	var fraccion_correcta3 = "1/%d" % ratones3
	
	if button_3.text == "Reintentar":
		get_tree().reload_current_scene()
		return
		
	if button_3.text == "Siguiente Ronda":
		#get_tree().change_scene_to_file("res://Assets/Scenes/Puzzle1.2.tscn")
		return
	
	if respuesta3 == fraccion_correcta3:
		label_3.text = "¡Correcto! Cada ratón recibe %s 🐭🧀" % respuesta3
		queso.position.x = 647
		queso.position.y = -2
		mouse.play("eat")
		button_2.text = "Siguiente Ronda"
	else:
		label_3.text = "Ups... la respuesta era %s" % fraccion_correcta3
		mouse.play("die")
		button_2.text = "Reintentar"
