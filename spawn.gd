extends Node

class_name Spawn

@export var temporizador: Timer
@export var camino_enemigos: Path2D

@export var tiempo_entre_enemigos: float = 1.0
@export var enemigos_por_oleada: int = 5
var enemigos_generados: int

signal crear_enemigo

func comenzar_oleada():
	enemigos_generados = 0
	temporizador.start()

func _on_timer_timeout():
	if enemigos_generados < enemigos_por_oleada:
		crear_enemigo.emit()
		enemigos_generados += 1
	else:
		temporizador.stop() # Detiene el spawner cuando termina la oleada
		print("Se spawnearon todos los enemigos")
