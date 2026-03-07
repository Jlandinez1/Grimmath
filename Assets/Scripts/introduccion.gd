extends Node2D

@onready var coin: Area2D = $Coin
@onready var hud: CanvasLayer = $HUD

func _ready() -> void:
	hud.visible = false

func _on_coin_body_entered(body: Node2D) -> void:
	hud.visible = true
