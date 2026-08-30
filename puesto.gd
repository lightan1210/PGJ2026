extends Node2D

class_name Puesto

signal mostrar_opciones
signal ocultar_opciones
signal esperar_opcion

func _ready() -> void:
	pass
	
func _on_area_input_event(_viewport: Node, event: InputEvent, _shape_idx: int):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		if(!$Visual/OpcionesAnimales.visible):
			mostrar_opciones.emit()
			var opcion = await esperar_opcion
			if(opcion != "CANCELAR"):
				EventBus.preparar_construccion.emit(opcion, self)
			else:
				ocultar_opciones.emit()
		else:
			esperar_opcion.emit("CANCELAR")
