extends Node2D

# Lista de números para practicar raíces (puedes agregar más)
var numeros = [16, 25, 36, 49, 64, 81, 100]
var numero_actual : int

@onready var label_numero: Label = $CHEESE/Rock/Label
@onready var input_respuesta: LineEdit = $LineEdit
@onready var boton_confirmar: Button = $Button
@onready var label_feedback: Label = $Label2

func _ready():
	generar_nuevo_numero()
	boton_confirmar.pressed.connect(_on_boton_confirmar_pressed)

# Genera un nuevo bloque con un número
func generar_nuevo_numero():
	numero_actual = numeros[randi() % numeros.size()]
	label_numero.text = str(numero_actual)
	input_respuesta.text = ""
	label_feedback.text = "Escribe la raíz cuadrada"

# Cuando el jugador presiona el botón
func _on_boton_confirmar_pressed():
	var respuesta = input_respuesta.text.to_int()
	var raiz = int(sqrt(numero_actual))

	if respuesta == raiz:
		label_feedback.text = "✅ Correcto, rompiste el bloque!"
		await get_tree().create_timer(1.5).timeout
		generar_nuevo_numero()
	else:
		label_feedback.text = "❌ Incorrecto, intenta otra vez"
