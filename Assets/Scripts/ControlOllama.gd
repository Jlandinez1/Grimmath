extends Control

@onready var http_request := $HTTPRequest
@onready var entrada := $MarginContainer/VBoxContainer/Entrada
@onready var buscar := $MarginContainer/VBoxContainer/Buscar
@onready var respuesta := $MarginContainer/VBoxContainer/ScrollContainer/Respuesta

func _ready():
	http_request.request_completed.connect(_on_request_completed)
	buscar.pressed.connect(_on_buscar_pressed)


func _on_buscar_pressed():
	var pregunta = entrada.text.strip_edges()
	if pregunta.is_empty():
		respuesta.text = "Por favor, escribe una pregunta."
		return

	respuesta.text = "Pensando..."
	preguntar_a_ollama(pregunta)


func preguntar_a_ollama(prompt_text: String) -> void:
	var url = "http://localhost:11434/api/generate"
	var headers = ["Content-Type: application/json"]
	var json_body := {
		"model": "llama2",
		"prompt": prompt_text,
		"stream": false
	}

	var json_string = JSON.stringify(json_body)

	var error = http_request.request(
		url,
		headers,
		HTTPClient.METHOD_POST,
		json_string
	)

	if error != OK:
		respuesta.text = "Error al enviar solicitud: %s" % error


func _on_request_completed(result: int, response_code: int, headers: PackedStringArray, body: PackedByteArray) -> void:
	if response_code == 200:
		var json = JSON.new()
		var parse_result = json.parse(body.get_string_from_utf8())
		if parse_result == OK:
			var data = json.get_data()
			respuesta.text = data.get("response", "[Sin respuesta]")
		else:
			respuesta.text = "Error al leer la respuesta."
	else:
		respuesta.text = "Error HTTP %s" % response_code



func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://Assets/Scenes/GameStarts.tscn")
