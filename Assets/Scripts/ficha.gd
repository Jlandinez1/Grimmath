extends Button

@export var operacion: String = "5 + 3"
@export var respuesta_correcta: int = 8
@onready var panel_pregunta: Control = $"../../../Panel_Pregunta"
var resuelta_flag := false
signal resuelta

func _ready():
	text = "?"  # La ficha muestra un símbolo para indicar que está oculta
	size_flags_horizontal = Control.SIZE_EXPAND_FILL
	size_flags_vertical = Control.SIZE_EXPAND_FILL
	custom_minimum_size = Vector2(32, 32)

func _pressed():
	panel_pregunta.mostrar_pregunta(self, operacion, respuesta_correcta)

func revelar():
	if not resuelta_flag:
		resuelta_flag = true
		text = ""
		disabled = true
		emit_signal("resuelta")
