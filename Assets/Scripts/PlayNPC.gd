extends Area2D

@onready var label: Label = $Label
@onready var npc: Sprite2D = $NPC
var jugador_en_area: bool = false

@onready var control: Control = $CanvasLayer/Control
@onready var operaciones_basicas: Button = $"CanvasLayer/Control/VBoxContainer2/Operaciones Basicas"
@onready var numeros_primos: Button = $"CanvasLayer/Control/VBoxContainer2/Numeros Primos"
@onready var potenciacion: Button = $CanvasLayer/Control/VBoxContainer2/Potenciacion
@onready var mcm_y_mcd: Button = $"CanvasLayer/Control/VBoxContainer2/MCM y MCD"
@onready var fracciones: Button = $CanvasLayer/Control/VBoxContainer2/Fracciones

func _ready() -> void:
	control.visible = false
	label.visible = false
	npc.visible = true

func _on_body_entered(body: Node) -> void:
	if body.name == "Player":
		label.visible = true
		npc.visible = true
		jugador_en_area = true
		
func _on_body_exited(body: Node) -> void:
	if body.name == "Player":
		label.visible = false
		jugador_en_area = false
		control.visible = false  # opcional, para cerrar menú si se va

func _input(event: InputEvent) -> void:
	if jugador_en_area and event.is_action_pressed("Play"):
		control.visible = !control.visible  # alternar menú

func _on_fracciones_pressed() -> void:
	get_tree().change_scene_to_file("res://Assets/Scenes/cheese.tscn")

func _on_numeros_primos_pressed() -> void:
	get_tree().change_scene_to_file("res://Assets/Scenes/numeros_primos.tscn")

func _on_mcm_y_mcd_pressed() -> void:
	get_tree().change_scene_to_file("res://Assets/Scenes/mcm_mcd.tscn")

func _on_operaciones_basicas_pressed() -> void:
	get_tree().change_scene_to_file("res://Assets/Scenes/operaciones_basicas.tscn")

func _on_potenciacion_pressed() -> void:
	get_tree().change_scene_to_file("res://Assets/Scenes/poten_radi.tscn")
