extends TextureButton

@export var operacion: String = "5 + 3"
@export var respuesta_correcta: int = 8
@onready var panel_pregunta = $"../PanelPregunta"

func _pressed():
	panel_pregunta.mostrar_pregunta(self, operacion, respuesta_correcta)

func revelar():
	visible = false  # Desaparece la ficha
