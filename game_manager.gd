extends Node

var spawn: Spawn
var hud: Control

@export var rondas: int = 1
var defensores: Array[Defensor] = []
var ronda_actual: int
var enemigos_ronda: int
var enemigos_ronda_actual: int

var base_destruida: bool

#@export var recursos_defensores: Dictionary[String, ResDefensor]

var defensor

const TAMANO_BASE = Vector2(1152, 648)

signal enemigos_desaparecidos
signal crear_defensor
signal inicializar_rondas
signal actualizar_ronda

func _ready() -> void:
	defensor = preload("res://defensor/defensor.tscn")
	base_destruida = false
	ronda_actual = 1
	inicializar_rondas.emit(ronda_actual, rondas)
	spawn = $SpawnEnemigos
	
	enemigos_ronda = spawn.enemigos_por_oleada
	#crear_defensor.emit("HUINA",Vector2(375.0, 411.0))
	EventBus.base_destruida.connect(_on_base_destruida)
	EventBus.enemigo_muerto.connect(_on_enemigo_fuera)
	EventBus.llegada_base.connect(_on_enemigo_fuera)
	EventBus.preparar_construccion.connect(_on_preparar_construccion)
	iniciar_juego()
	
	#get_viewport().size_changed.connect(_ajustar_path)
	#_ajustar_path()
#
#func _ajustar_path():
	#print("HOLA")
	#var tamano_actual = get_viewport_rect().size
	#
	#var escala = min(
		#tamano_actual.x / TAMANO_BASE.x,
		#tamano_actual.y / TAMANO_BASE.y
	#)
	#
	#spawn.scale = Vector2.ONE * escala
	

func iniciar_juego():
	
	while(ronda_actual <= rondas):
		enemigos_ronda_actual = 0
		spawn.comenzar_oleada()
		await enemigos_desaparecidos
		print("OLEADA COMPLETADA")
		ronda_actual += 1
		actualizar_ronda.emit(ronda_actual)
		
	print("JUEGO TERMINADO")
	get_tree().change_scene_to_file("res://menu.tscn")
	
func _on_enemigo_fuera(_dano):
	enemigos_ronda_actual += 1
	if(enemigos_ronda_actual == enemigos_ronda and $CaminoEnemigos.get_child_count() == 1 and !base_destruida):
		print("pasaron: ", enemigos_ronda_actual, " enemigos")
		enemigos_desaparecidos.emit()

func _on_base_destruida():
	base_destruida = true
	print("TE DESTRUYERON LA BASE :(")
	get_tree().change_scene_to_file("res://game_over.tscn")

func _on_preparar_construccion(animal: String, puesto: Puesto):
	crear_defensor.emit(animal,puesto)
