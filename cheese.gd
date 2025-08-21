extends Node2D

var ratones : int = 0
var cortes : int = 0

@onready var queso = $Sprite2D
@onready var label = $Label
@onready var btn_comprobar = $Button

func _ready():
	iniciar_nivel()

func iniciar_nivel():
	# Generar número aleatorio de ratones entre 2 y 6
	ratones = randi_range(2, 6)
	cortes = 0
	label.text = "Hay %d ratones, divide el queso en %d partes." % [ratones, ratones]
	# Quitar cortes anteriores
	if has_node("Line2D"):
		$Line2D.clear_points()

func _input(event):
	# El jugador hace clic para "cortar" el queso
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var pos = event.position
		cortes += 1
		if has_node("Line2D"):
			$Line2D.add_point(pos)
		print("Corte número:", cortes)

func _on_Button_pressed():
	if cortes == ratones:
		label.text = "¡Correcto! Cada ratón tiene su pedazo 🐭🧀"
	else:
		label.text = "Ups... hiciste %d cortes y eran %d." % [cortes, ratones]
