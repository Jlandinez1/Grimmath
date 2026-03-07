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
@onready var confirm_dialog: ConfirmationDialog = $CanvasLayer/ConfirmationDialog

@onready var mone1: Label = $"CanvasLayer/Control/VBoxContainer2/Operaciones Basicas/Label"
@onready var mone2: Label = $"CanvasLayer/Control/VBoxContainer2/Numeros Primos/Label"
@onready var mone3: Label = $CanvasLayer/Control/VBoxContainer2/Potenciacion/Label
@onready var mone4: Label = $"CanvasLayer/Control/VBoxContainer2/MCM y MCD/Label"
@onready var mone5: Label = $CanvasLayer/Control/VBoxContainer2/Fracciones/Label


# Para guardar qué nivel intenta desbloquear
var nivel_en_espera: String = ""
var escena_en_espera: String = ""

# Costos de desbloqueo
var costos = {
	"fracciones": 1,
	"numeros_primos": 3,
	"mcm_mcd": 2,
	"operaciones_basicas": 3,
	"potenciacion": 1
}

func _ready() -> void:
	control.visible = false
	label.visible = false
	npc.visible = true
	confirm_dialog.visible = false
	confirm_dialog.get_ok_button().text = "Comprar"
	confirm_dialog.get_cancel_button().text = "Cancelar"
	
	if GameManager.nivel_esta_desbloqueado("operaciones_basicas"):
		mone1.visible = false
	if GameManager.nivel_esta_desbloqueado("numeros_primos"):
		mone2.visible = false
	if GameManager.nivel_esta_desbloqueado("potenciacion"):
		mone3.visible = false
	if GameManager.nivel_esta_desbloqueado("mcm_mcd"):
		mone4.visible = false
	if GameManager.nivel_esta_desbloqueado("fracciones"):
		mone5.visible = false

func _on_body_entered(body: Node) -> void:
	if body.name == "Player":
		label.visible = true
		npc.visible = true
		jugador_en_area = true
		
func _on_body_exited(body: Node) -> void:
	if body.name == "Player":
		label.visible = false
		jugador_en_area = false
		control.visible = false  

func _input(event: InputEvent) -> void:
	if jugador_en_area and event.is_action_pressed("Play"):
		control.visible = !control.visible  

# --------------------------
# BOTONES DE NIVELES
# --------------------------
func _on_fracciones_pressed() -> void:
	entrar_o_desbloquear("fracciones", "res://Assets/Scenes/cheese.tscn")

func _on_numeros_primos_pressed() -> void:
	entrar_o_desbloquear("numeros_primos", "res://Assets/Scenes/numeros_primos.tscn")

func _on_mcm_y_mcd_pressed() -> void:
	entrar_o_desbloquear("mcm_mcd", "res://Assets/Scenes/mcm_mcd.tscn")

func _on_operaciones_basicas_pressed() -> void:
	entrar_o_desbloquear("operaciones_basicas", "res://Assets/Scenes/operaciones_basicas.tscn")

func _on_potenciacion_pressed() -> void:
	entrar_o_desbloquear("potenciacion", "res://Assets/Scenes/poten_radi.tscn")

# --------------------------
# DESBLOQUEO CON CONFIRMACIÓN
# --------------------------
func entrar_o_desbloquear(nombre: String, escena: String) -> void:
	if GameManager.nivel_esta_desbloqueado(nombre):
		get_tree().change_scene_to_file(escena)
	else:
		var costo = costos.get(nombre, 1)
		if GameManager.coins >= costo:
			# Guardamos el nivel que intentamos comprar
			nivel_en_espera = nombre
			escena_en_espera = escena
			confirm_dialog.dialog_text = "¿Quieres comprar '" + nombre + "' por " + str(costo) + " monedas?"
			confirm_dialog.popup_centered()
		else:
			print("No tienes suficientes monedas para desbloquear ", nombre)

# --------------------------
# Cuando el jugador confirma la compra
# --------------------------

func _on_confirmation_dialog_confirmed() -> void:
	if nivel_en_espera != "":
		if GameManager.desbloquear_nivel(nivel_en_espera, costos.get(nivel_en_espera, 1)):
			# 🔹 Ocultar el label del nivel recién comprado
			match nivel_en_espera:
				"operaciones_basicas":
					mone1.visible = false
				"numeros_primos":
					mone2.visible = false
				"potenciacion":
					mone3.visible = false
				"mcm_mcd":
					mone4.visible = false
				"fracciones":
					mone5.visible = false
					
			get_tree().change_scene_to_file(escena_en_espera)
		nivel_en_espera = ""
		escena_en_espera = ""
