extends Node2D

#Variables MCM
@onready var lock: Area2D = $Lock
@onready var key: Area2D = $Key
@onready var camera: Camera2D = $Camera2D
@onready var incorrect_key: Area2D = $Incorrect_Key
@onready var incorrect_key_2: Area2D = $Incorrect_Key2
@onready var next_level: Timer = $NextLevel

#Variables MCD
@onready var lock_mcd: Area2D = $MCD/LockMCD
@onready var key_mcd: Area2D = $MCD/KeyMCD
@onready var incorrect_key_mcd: Area2D = $MCD/Incorrect_KeyMCD
@onready var incorrect_key_mcd_2: Area2D = $MCD/Incorrect_KeyMCD2
@onready var end: Timer = $Ending/End
@onready var score: Timer = $Ending/Score

func _on_entendido_pressed() -> void:
	camera.position.x = 580
	camera.position.y = 306
	

func _ready() -> void:
	GameManager.menu_scene = "res://Assets/Scenes/world.tscn"
	randomize()
	camera.position.x = -1105
	camera.zoom.x = 0.8
	camera.zoom.y = 0.8

	# Generar números del candado
	var a := randi_range(2, 16)
	var b := randi_range(2, 16)
	lock.set_numbers(a, b)

	# Calcular MCM
	var correct_value := mcm(a, b)

	# Configurar la llave
	key.set_value(correct_value)
	key.set_start_position(key.global_position)

	# Obtén el ancho de la pantalla
	var screen_width = get_viewport().get_visible_rect().size.x

	# Posición Y fija (siempre en el mismo nivel vertical)
	var y_pos = 523  

	# Generar posiciones X distintas
	var pos1 = randi_range(50, screen_width - 50)
	var pos2 = randi_range(50, screen_width - 50)

	# Asegurarse que no sean iguales (o muy cercanas)
	while abs(pos2 - pos1) < 400: # separadas al menos 100px
		pos2 = randi_range(50, screen_width - 50)

	# Asignar posiciones
	key.position = Vector2(pos1, y_pos)
	incorrect_key.position = Vector2(pos2, y_pos)
	incorrect_key_2.position = Vector2(pos2, y_pos)
	

func _on_next_level_timeout():
	camera.position.x = 2500
	next_level.queue_free()
#MCD
func _on_ack_pressed() -> void:
	camera.position.x = 4500

	# Generar números del candado MCD
	var a := randi_range(2, 20)
	var b := randi_range(2, 20)
	lock_mcd.set_numbers(a, b)

	# Calcular MCD
	var correct_value := mcd(a, b)

	# Configurar la llave correcta de MCD
	key_mcd.set_value(correct_value)
	key_mcd.set_start_position(key_mcd.global_position)


func _on_score_timeout() -> void:
	camera.position.x = 6500


func _on_end_timeout() -> void:
	get_tree().change_scene_to_file("res://Assets/Scenes/world.tscn")

func mcm(a:int, b:int) -> int:
	return int((a * b) / mcd(a, b))

func mcd(a:int, b:int) -> int:
	while b != 0:
		var t := b
		b = a % b
		a = t
	return a
