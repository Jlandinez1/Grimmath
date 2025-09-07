extends Control

func volume (bus_index, value): #Funcion para el volumen
	AudioServer.set_bus_volume_db(bus_index,value) #Definimos los decibeles del sonido con ayuda de AudioServer

func _on_back_pressed() -> void: #Con esta funcion volvemos al menu principal
	get_tree().change_scene_to_file("res://Assets/Scenes/menu.tscn")
	
func _on_option_button_item_selected(index): #Creamos la funcion para hacer que el juego sea en:
	if index == 0: #Ventana
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
	elif index == 1: #Pantalla completa
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)

func _on_volume_value_changed(value): #Aca manejamos la señal del volumen con ayuda de la funcion volume
	volume(0, value)
