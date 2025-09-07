extends Node2D

var ficha_actual
var respuesta_correcta

@onready var label_pregunta = $Label
@onready var input_respuesta = $LineEdit

func mostrar_pregunta(ficha, operacion, respuesta):
	ficha_actual = ficha
	respuesta_correcta = respuesta
	label_pregunta.text = "Resuelve: " + operacion
	input_respuesta.text = ""
	visible = true

func _on_confirmar_pressed():
	if input_respuesta.text.to_int() == respuesta_correcta:
		ficha_actual.revelar()
		visible = false
	else:
		label_pregunta.text = "¡Intenta de nuevo! " + label_pregunta.text
