extends Control


func _on_continue_game_pressed() -> void:
	if FileAccess.file_exists("user://savegame.cfg"):
		get_tree().change_scene_to_file("res://Assets/Scenes/world.tscn")
	else:
		get_tree().change_scene_to_file("res://Assets/Scenes/introduccion.tscn")

func _on_new_game_pressed() -> void:
	GameManager.nuevo_juego()
	get_tree().change_scene_to_file("res://Assets/Scenes/introduccion.tscn")
	
