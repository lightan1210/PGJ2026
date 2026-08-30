extends Node

class_name OpcionesAnimales

var logica_puesto : Puesto

signal opcion_elegida

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	logica_puesto = get_parent().get_parent()
	opcion_elegida.connect(_on_opcion_elegida)

func _on_opcion_elegida(eleccion: String):
	if(eleccion == "CANCELAR"):
		logica_puesto.esperar_opcion.emit("CANCELAR")
	else:
		logica_puesto.esperar_opcion.emit(eleccion)
