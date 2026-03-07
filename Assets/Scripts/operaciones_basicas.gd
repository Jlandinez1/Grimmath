extends Node2D

@export var columnas: int = 10
@export var filas: int = 12
@onready var grid: GridContainer = $Node/GridContainer
@onready var camera: Camera2D = $Camera2D
@onready var him: Timer = $FINISH/HIM
var dificultad

var fichas_totales: int = 120
var fichas_resueltas: int = 0
var victoria := false

func _ready():
	camera.position.x = -1380
	camera.position.y = 320
	GameManager.menu_scene = "res://Assets/Scenes/world.tscn"

func _on_entendido_pressed() -> void:
	camera.position.x = 2526
	camera.position.y =220
	
	
func crear_celdas() -> void:
	# Configurar el grid
	grid.columns = columnas

	# Crear fichas
	for i in range(columnas * filas):
		var ficha = preload("res://Assets/Scenes/ficha.tscn").instantiate()

		# Generar operación aleatoria
		var a = randi_range(1, 30)
		var b = randi_range(1, 30)
		var c = randi_range(1, 4)

		if c == 1:
			# Suma
			ficha.operacion = str(a) + " + " + str(b)
			ficha.respuesta_correcta = a + b
		elif c == 2:
			# Resta (asegurando resultado positivo)
			a = randi_range(15, 30)
			b = randi_range(1, 15)
			ficha.operacion = str(a) + " - " + str(b)
			ficha.respuesta_correcta = a - b
		elif c == 3:
			while a % b != 0:
				a = randi_range(1, 30)
				b = randi_range(1, 30)
			ficha.operacion = str(a) + " / " + str(b)
			ficha.respuesta_correcta = a / b
		elif c == 4:
			# Multiplicación
			a = randi_range(1, 15)
			b = randi_range(1, 15)
			ficha.operacion = str(a) + " x " + str(b)
			ficha.respuesta_correcta = a * b

		ficha.resuelta.connect(_on_ficha_resuelta)
		grid.add_child(ficha)
		
func _on_ficha_resuelta():
	fichas_resueltas += 1
	print("Fichas resueltas: %d / %d" % [fichas_resueltas, fichas_totales])

	if fichas_resueltas == fichas_totales:
		camera.position.x = 2526
		camera.position.y = -456
		him.start()
		print("🎉 ¡Victoria!")
		GameManager.add_score()
		GameManager.add_score()
		GameManager.add_score()

func _on_him_timeout():
	get_tree().change_scene_to_file("res://Assets/Scenes/world.tscn")


func _on_izzy_pressed() -> void:
	dificultad = 1
	columnas = 5
	filas = 5
	fichas_totales = 25
	crear_celdas()
	camera.position.x = 565
	camera.position.y = 320

func _on_mid_pressed() -> void:
	dificultad = 2
	columnas = 8
	filas = 8
	fichas_totales = 64
	crear_celdas()
	camera.position.x = 565
	camera.position.y = 320

func _on_hard_pressed() -> void:
	dificultad = 3
	columnas = 10
	filas = 12
	fichas_totales = 120
	crear_celdas()
	camera.position.x = 565
	camera.position.y = 320
