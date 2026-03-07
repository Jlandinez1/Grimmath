extends Node2D

# Cantidad de bloques de la torre
var cantidad_bloques = 15

@onready var mouse: CharacterBody2D = $Mouse
@onready var torre: VBoxContainer = $torre
@onready var camera: Camera2D = $Mouse/Camera2D
@onready var label_feedback: Label = $Mouse/Camera2D/Label_Feedback
@onready var input_respuesta: LineEdit = $Mouse/Camera2D/Input_Respuesta
@onready var boton_confirmar: Button = $Mouse/Camera2D/boton_confirmar
@onready var finish: Timer = $Ending/Finish
@onready var score: Timer = $Ending/Score

var regex := RegEx.new()
var base_actual: int

func _ready():
	GameManager.menu_scene = "res://Assets/Scenes/world.tscn"
	mouse.position.x = 0
	mouse.position.y = -0.925
	camera.position.x = -4346
	camera.position.y =758
	label_feedback.position.x = 4177
	label_feedback.position.y = -897
	input_respuesta.position.x = 4471
	input_respuesta.position.y = -806
	boton_confirmar.position.x = 4471
	boton_confirmar.position.y = -764
	
	regex.compile("[^0-9]")

	randomize()  # Semilla aleatoria para que no se repitan siempre
	# Configuramos los bloques con cuadrados aleatorios
	for i in range(torre.get_child_count()):
		if i < cantidad_bloques:
			var bloque = torre.get_child(i)
			var n = randi_range(2, 15)  # número base (puedes ajustar rango)
			var cuadrado = n * n
			bloque.get_node("Label").text = str(cuadrado)
		else:
			torre.get_child(i).queue_free()
	
	boton_confirmar.pressed.connect(_on_boton_confirmar_pressed)


# Cuando el jugador confirma
func _on_boton_confirmar_pressed():
	var bloque = torre.get_child(0)  # siempre el primero
	var numero = int(bloque.get_node("Label").text)
	var respuesta = input_respuesta.text.to_int()
	var raiz = int(sqrt(numero))
	
	if torre.get_child_count() == 1 and respuesta == raiz:
		label_feedback.text = "✅ Correcto, bloque destruido!"
		bloque.queue_free()
		input_respuesta.text = ""
		score.start()
		finish.start()
		return
		
	if respuesta == raiz:
		label_feedback.text = "✅ Correcto, bloque destruido!"
		bloque.queue_free()
		input_respuesta.text = ""
	else:
		label_feedback.text = "❌ Incorrecto, intenta otra vez"

func _on_ack_pressed() -> void:
	camera.position.x = -2
	camera.position.y = 60
	label_feedback.position.x = -168
	label_feedback.position.y = -193
	input_respuesta.position.x = 126
	input_respuesta.position.y = -102
	boton_confirmar.position.x = 126
	boton_confirmar.position.y = -60
	

func _on_finish_timeout() -> void:
	get_tree().change_scene_to_file("res://Assets/Scenes/world.tscn")

func _on_score_timeout() -> void:
	label_feedback.text = "🎉 ¡La torre ya fue destruida!"
	camera.position.x = 0
	camera.position.y = -100
	mouse.position.x = 3483
	mouse.position.y = 694
	var tween = get_tree().create_tween()
	for i in 6:
		tween.tween_property(mouse, "position:y", 688, 0.5)
		tween.tween_property(mouse, "position:y", 694, 0.5)
	label_feedback.visible = false
	input_respuesta.visible = false
	boton_confirmar.visible = false
	GameManager.add_score()
	GameManager.add_score()

func _on_input_respuesta_text_changed(new_text: String) -> void:
# Reemplaza todo lo que no sea número por vacío
	var solo_numeros = regex.sub(new_text, "", true)

	# Si hubo cambios, actualiza el texto del LineEdit
	if solo_numeros != new_text:
		input_respuesta.text = solo_numeros
