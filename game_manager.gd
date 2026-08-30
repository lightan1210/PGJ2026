extends Node

var spawn: Spawn

@export var rondas: int = 1
var defensores: Array[Defensor] = []
var ronda_actual: int
var enemigos_ronda: int
var enemigos_ronda_actual: int

var base_destruida: bool

#@export var recursos_defensores: Dictionary[String, ResDefensor]

var defensor

signal enemigos_desaparecidos
signal crear_enemigo

func _ready() -> void:
	defensor = preload("res://defensor/defensor.tscn")
	base_destruida = false
	ronda_actual = 1
	spawn = $SpawnEnemigos
	enemigos_ronda = spawn.enemigos_por_oleada
	#crear_enemigo.emit("HUINA",Vector2(375.0, 411.0))
	EventBus.base_destruida.connect(_on_base_destruida)
	EventBus.llegada_base.connect(_on_enemigo_fuera)
	EventBus.enemigo_muerto.connect(_on_enemigo_fuera)
	EventBus.preparar_construccion.connect(_on_preparar_construccion)
	iniciar_juego()

func iniciar_juego():
	
	while(ronda_actual <= rondas):
		enemigos_ronda_actual = 0
		spawn.comenzar_oleada()
		await enemigos_desaparecidos
		print("OLEADA COMPLETADA")
		ronda_actual += 1
		
	print("JUEGO TERMINADO")
	get_tree().quit()

func _on_enemigo_fuera(_dano):
	enemigos_ronda_actual += 1
	if(enemigos_ronda_actual == enemigos_ronda and !base_destruida):
		enemigos_desaparecidos.emit()

func _on_base_destruida():
	base_destruida = true
	print("TE DESTRUYERON LA BASE :(")
	get_tree().quit()

func _on_preparar_construccion(puesto: Puesto):
	crear_enemigo.emit("LECHUZA",puesto)
