extends Control

func volume (bus_index, value):
	AudioServer.set_bus_volume_db(bus_index,value)

func _on_resolution_pressed() -> void:
	pass # Replace with function body.

func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://Assets/Scenes/menu.tscn")


func _on_volume_value_changed(value):
	volume(0, value)
