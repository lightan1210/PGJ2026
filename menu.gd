extends Control

func _on_jugar_pressed():
	get_tree().change_scene_to_file("res://nivel_1.tscn")
	pass # Replace with function body.

func _on_instrucciones_pressed():
	$Visual/TextoInstrucciones.visible = true
	$Visual/TextoInstrucciones/Volver.visible = true
	$Visual/Creditos.mouse_filter = MOUSE_FILTER_IGNORE
	
	$Visual/TextoCreditos.visible = false
	$Visual/TextoCreditos/Volver.visible = false

func _on_creditos_pressed():
	$Visual/TextoCreditos.visible = true
	$Visual/TextoCreditos/Volver.visible = true
	
	$Visual/TextoInstrucciones.visible = false
	$Visual/TextoInstrucciones/Volver.visible = false

func _on_volver_pressed():
	$Visual/Creditos.mouse_filter = MOUSE_FILTER_STOP
	$Visual/TextoInstrucciones.visible = false
	$Visual/TextoCreditos.visible = false
