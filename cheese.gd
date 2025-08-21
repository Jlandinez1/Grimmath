extends Node2D

var ratones : int = 0
@onready var label = $Label
@onready var input = $LineEdit
@onready var btn = $Button
@onready var mouse: AnimatedSprite2D = $Mouse


func _ready():
	iniciar_nivel()

func iniciar_nivel():
	ratones = randi_range(2, 8)  # Entre 2 y 8 ratones
	label.text = "Hay %d ratones. ¿Qué fracción de queso le toca a cada uno?" % ratones
	input.text = ""  # limpiar entrada
	btn.text = "Enviar Respuesta"
	mouse.play("idle")
	mouse.position.x = -259
	mouse.position.y = 20

func _on_button_pressed():
	var respuesta = input.text.strip_edges()
	var fraccion_correcta = "1/%d" % ratones
	
	if btn.text == "Reintentar":
		get_tree().reload_current_scene()
		return
	
	if respuesta == fraccion_correcta:
		label.text = "¡Correcto! Cada ratón recibe %s 🐭🧀" % respuesta
		mouse.position.x = -37
		mouse.position.y = 20
		
		mouse.play("eat")
	else:
		label.text = "Ups... la respuesta era %s" % fraccion_correcta
		mouse.play("die")
		btn.text = "Reintentar"
