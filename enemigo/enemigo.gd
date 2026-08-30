extends PathFollow2D

class_name Enemigo

signal actualizar_vida
signal muerto
signal llegada_base

@warning_ignore("unused_signal")
signal mirar_derecha(derecha: bool)

@export var velocidad: float = 450.0
@export var vida_maxima: int = 5
@export var chillidos: Array[AudioStreamWAV]

var ultima_x = 0.0

@onready var sonido = $Sonido

var vida_actual: int :
	set(nueva_vida):
		vida_actual = nueva_vida
		actualizar_vida.emit(vida_actual)
		sonido.stream = chillidos[randi_range(0,1)]
		sonido.play()
		if(!vida_actual):
			velocidad = 0.0
			set_process(false)
			muerto.emit()
			EventBus.enemigo_muerto.emit(0)
			queue_free()
		
@export var recompensa: int = 10
@export var dano: int = 1

func _ready():
	sonido.stream = chillidos[randi_range(0,1)]
	sonido.play()
	vida_actual = vida_maxima

func _process(delta: float) -> void:
	progress += velocidad * delta
	
	if progress_ratio >= 1.0:
		llegada_a_base()

func recibir_dano(cantidad: int) -> void:
	vida_actual = max(0, vida_actual - cantidad)

func llegada_a_base() -> void:
	print("EN BASE")
	llegada_base.emit(dano)
	EventBus.llegada_base.emit(dano)
	set_process(false)
	queue_free()
