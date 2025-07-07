extends Area2D

@onready var game_manager: Node = %GameManager
@onready var animation_player: AnimationPlayer = $AnimationPlayer


# Señal q se activa
func _on_body_entered(body):
	#Para que solo el jugador lo pueda agarrar se puede acomodar la capa y la mascara o el siguiente codigo:
	#	if body.name == "Player":  # Ajusta "Player" al nombre de tu nodo del jugador
		game_manager.add_point()
		animation_player.play("pickup")
