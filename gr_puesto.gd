extends Node

var logica_puesto : Puesto

var opciones_animales

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	opciones_animales = $OpcionesAnimales
	logica_puesto = get_parent()
	logica_puesto.mostrar_opciones.connect(_on_mostrar_opciones)
	logica_puesto.ocultar_opciones.connect(_on_ocultar_opciones)

func _on_mostrar_opciones():
	opciones_animales.visible = true

func _on_ocultar_opciones():
	opciones_animales.visible = false
