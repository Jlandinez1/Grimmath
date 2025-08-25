extends Control

#Cuando se presiona el boton de play nos manda a la escena principal del juego
func _on_play_pressed():
	get_tree().change_scene_to_file("res://Assets/Scenes/world.tscn")

#Cuando se presiona el boton de opciones nos manda a un menu secundario en el que podemos ajustar detalles
func _on_settings_pressed():
	get_tree().change_scene_to_file("res://Assets/Scenes/options.tscn")

#Cuando se presiona el boton de salir nos saca del juego
func _on_quit_pressed():
	get_tree().quit()
