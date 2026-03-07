extends Area2D
@onready var label: Label = $Label
var jugador_en_area: bool = false

func _ready() -> void:
	label.visible = false

func _on_body_entered(body: Node) -> void:
	label.visible = true
	jugador_en_area = true

func _on_body_exited(body: Node) -> void:
	if body.name == "Player":
		label.visible = false
		jugador_en_area = false
		
func _input(event: InputEvent) -> void:
	if jugador_en_area and event.is_action_pressed("Play"):
		get_tree().change_scene_to_file("res://Assets/Scenes/world.tscn")
