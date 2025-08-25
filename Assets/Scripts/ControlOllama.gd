extends Node2D

#Variables
@onready var http_request = $HTTPRequest
@onready var entrada = $MarginContainer/VBoxContainer/Entrada
@onready var respuesta = $MarginContainer/VBoxContainer/ScrollContainer/Respuesta
@onready var fab_i_an: AnimatedSprite2D = $FabIAn
@onready var buscar: Button = $MarginContainer/VBoxContainer/Buscar

#En la funcion ready conectamos la señal al metodo a su vez que iniciamos la animacion idle de fab-IA_n
func _ready() -> void:
	http_request.request_completed.connect(_on_request_completed)
	fab_i_an.play("idle")

#Cuando el usuario presiona el boton buscar se llama a la funcion preguntar_a_ollama junto con la entrada
func _on_buscar_pressed():
	preguntar_a_ollama(entrada.text) #La entrada es el texto que el usuario ingreso
	respuesta.text = "procesando..." #Muestra la palabra procesando mientras que da la respuesta
	
	if buscar.text == "Hacer otra Consulta": #Si el boton buscar dice "Hacer otra consulta"
		respuesta.text = "" #El texto del label de Respuesta queda en blanco
		buscar.text = "Buscar" #El boton vuelve a decir "Buscar"
		fab_i_an.play("idle") #fab-IA_n Vuelve a su animacion idle
		return

#Funcion preguntar_a_ollama
func preguntar_a_ollama(prompt_text: String) -> void:
	var url = "http://localhost:11434/api/generate" #Dirección del servidor al que se le va a enviar la petición
	var headers = ["Content-Type: application/json"] #Son los encabezados HTTP que acompañan la petición.
	var json_body := { #Construimos un JSON para enviarle a la API de Ollama
		"model": "llama2", #Modelo de la ia
		"prompt": prompt_text, #Lo que escribio el usuario
#rol e instrucciones para el modelo, Aca se le dice el nombre, el idioma en el que responder y restricciones
		"system": "Eres un profesor de matemáticas llamado Fab-IA_n que SOLO responde en español. No hables de ningún otro tema que no sea matemáticas. En caso que te pregunte algo que no tenga que ver con matematicas responde que no puedes responder eso ya que solo sabes de matematicas y pregunta si hay algo mas en lo que puedas ayudar. Los temas principales de matematicas de los que vas a hablar son  operaciones básicas (suma, resta, multiplicacion, division), números primos, potenciación, radicación, Minimo Comun Multiplo, Maximo Comun Divisor y fracciones",
#El texto aparece completo en un momento en vez de ir generandose
		"stream": false
	}
#Convierte el JSON en texto y lo envía con un POST al servidor Ollama (localhost:11434).
	var json_string = JSON.stringify(json_body)
	var error = http_request.request(url, headers, HTTPClient.METHOD_POST, json_string)
	if error != OK:
		respuesta.text = "Error al enviar solicitud: %s" % error #Si genera error nos lo muestra

#Funcion cuando llega la respuesta de ollama
func _on_request_completed(result, response_code, headers, body):
	fab_i_an.play("talk") #Inicia la animacion en fab-IA_n de que habla
	buscar.text = "Hacer otra Consulta" #El texto del boton buscar cambia a "Hacer otra Consulta"

#Si la respuesta no fue codigo 200 nos muestra error
	if response_code != 200:
		respuesta.text = "Error HTTP: %s" % response_code
		return

#Convierte la respuesta en un JSON
	var json = JSON.parse_string(body.get_string_from_utf8())
	if json.has("response"):
		print(json["response"])
		respuesta.text = json["response"]
	else: #si no nos muestra error
		respuesta.text = "Error en la respuesta"
