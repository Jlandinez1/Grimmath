extends Control

func _on_play_pressed():
	get_tree().change_scene_to_file("res://Assets/Scenes/GameStarts.tscn")

func _on_settings_pressed():
	get_tree().change_scene_to_file("res://Assets/Scenes/options.tscn")


func _on_quit_pressed():
	get_tree().quit()
