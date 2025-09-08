extends Area2D

@onready var timer: Timer = $Timer
@onready var player: CharacterBody2D = $"../Player"
@onready var camera: Camera2D = $"../Player/Camera2D"

func _on_body_entered(body: Node2D) -> void:
	player.position.x = -23
	player.position.y = -20
