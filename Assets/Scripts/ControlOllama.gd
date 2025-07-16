extends Node2D

func _ready() -> void:
	$HTTPRequest.request_completed.connect(_on_request_completed)

func buscar():
	var _data = '{ "model": "' + "llama2" + '", "prompt":"'+ $MarginContainer/VBoxContainer/Entrada.text + '", "stream" : false }'
	print(_data)
	$HTTPRequest.request("http://localhost:11434/api/generate", [], HTTPClient.METHOD_POST, _data)
	$MarginContainer/VBoxContainer/ScrollContainer/Respuesta.text = "procesando..."


func _on_request_completed(result, response_code, headers, body):
	print("respuesta completa")
	var json = JSON.parse_string(body.get_string_from_utf8())
	print(json["response"])
	$HTTPRequest/MarginContainer/VBoxContainer/ScrollContainer/Respuesta.text = json["response"]
