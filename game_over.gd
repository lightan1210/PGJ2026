extends Control

func _on_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://menu.tscn")

func _on_cerrar_pressed() -> void:
	get_tree().quit()
