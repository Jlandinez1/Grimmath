extends Control

var ficha_actual
var respuesta_correcta

@onready var panel: Panel = $a/Panel
@onready var label_pregunta = $a/Panel/Label
@onready var input_respuesta = $a/Panel/LineEdit
@onready var boton_confirmar = $a/Panel/Button
@onready var button_2: Button = $a/Panel/Button2

func _ready():
	panel.visible = false
	boton_confirmar.pressed.connect(_on_confirmar_pressed)

func mostrar_pregunta(ficha, operacion, respuesta):
	panel.visible = true
	ficha_actual = ficha
	respuesta_correcta = respuesta
	label_pregunta.text = "Resuelve: " + operacion
	input_respuesta.text = ""
	print(respuesta_correcta)


func _on_confirmar_pressed():
	if input_respuesta.text.to_int() == respuesta_correcta:
		ficha_actual.revelar()
		panel.visible = false
	else:
		label_pregunta.text = "❌ Intenta de nuevo. " + label_pregunta.text
		panel.visible = false


func _on_button_2_pressed() -> void:
	panel.visible = false
