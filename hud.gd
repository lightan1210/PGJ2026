extends Node

class_name HUD

var game_manager

var rondas : HBoxContainer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	game_manager = get_parent()
	rondas = $Rondas
	game_manager.inicializar_rondas.connect(_on_inicializar_rondas)
	game_manager.actualizar_ronda.connect(_on_actualizar_ronda)

func _on_inicializar_rondas(actual: int, totales: int):
	if(actual < 10):
		rondas.find_child("RondaActual").text = "0"
	 
	rondas.find_child("RondaActual").text += str(actual)
	
	if(totales < 10):
		rondas.find_child("RondasTotales").text = "0"
	 
	rondas.find_child("RondasTotales").text += str(totales)

func _on_actualizar_ronda(nueva_ronda: int):
	if(nueva_ronda < 10):
		rondas.find_child("RondaActual").text = "0"
	 
	rondas.find_child("RondaActual").text += str(nueva_ronda)
