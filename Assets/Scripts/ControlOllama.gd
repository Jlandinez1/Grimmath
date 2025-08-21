extends Node2D

@onready var http_request = $HTTPRequest
@onready var entrada = $MarginContainer/VBoxContainer/Entrada
@onready var respuesta = $MarginContainer/VBoxContainer/ScrollContainer/Respuesta
@onready var fab_i_an: AnimatedSprite2D = $FabIAn
@onready var timer: Timer = $Timer
@onready var buscar: Button = $MarginContainer/VBoxContainer/Buscar


func _ready() -> void:
	http_request.request_completed.connect(_on_request_completed)
	fab_i_an.play("idle")

func _on_buscar_pressed():
	preguntar_a_ollama(entrada.text)
	respuesta.text = "procesando..."
	
	if buscar.text == "Hacer otra Consulta":
		respuesta.text = ""
		buscar.text = "Buscar"
		fab_i_an.play("idle")
		return

func preguntar_a_ollama(prompt_text: String) -> void:
	var url = "http://localhost:11434/api/generate"
	var headers = ["Content-Type: application/json"]
	var json_body := {
		"model": "llama2",
		"prompt": prompt_text,
		"system": "Eres un profesor de matemáticas llamado Fab-IA_n que SOLO responde en español. No hables de ningún otro tema que no sea matemáticas. En caso que te pregunte algo que no tenga que ver con matematicas responde que no puedes responder eso ya que solo sabes de matematicas y pregunta si hay algo mas en lo que puedas ayudar. Los temas principales de matematicas de los que vas a hablar son  operaciones básicas (suma, resta, multiplicacion, division), números primos, potenciación, radicación, Minimo Comun Multiplo, Maximo Comun Divisor y fracciones",
		"stream": false
	}
	var json_string = JSON.stringify(json_body)
	var error = http_request.request(url, headers, HTTPClient.METHOD_POST, json_string)
	if error != OK:
		respuesta.text = "Error al enviar solicitud: %s" % error

func _on_request_completed(result, response_code, headers, body):
	fab_i_an.play("talk")
	buscar.text = "Hacer otra Consulta"

	if response_code != 200:
		respuesta.text = "Error HTTP: %s" % response_code
		return

	var json = JSON.parse_string(body.get_string_from_utf8())
	if json.has("response"):
		print(json["response"])
		respuesta.text = json["response"]
	else:
		respuesta.text = "Error en la respuesta"
