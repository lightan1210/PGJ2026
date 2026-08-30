extends Node2D

class_name Defensor

@export var recurso: ResDefensor
@export var temporizador: Timer

var dano: int
var tiempo_espera: float

var enemigos_en_rango: Array[Area2D] = []
var objetivo_actual: Area2D = null

signal inicializar
signal ataque
signal ejecutar_animacion
signal actualizar_vista

func _ready():
	if(recurso):
		setup_recurso(recurso)

func setup_recurso(_recurso: ResDefensor):
	dano = _recurso.dano
	tiempo_espera = _recurso.tiempo_espera_ataque
	inicializar.emit(_recurso.sprites, _recurso.tiempo_espera_ataque, _recurso.radio_area_obsevacion)

func _process(_delta: float):
	buscar_enemigo()
	if objetivo_actual and temporizador.is_stopped():
		temporizador.start()

func buscar_enemigo():
	if !objetivo_actual or !is_instance_valid(objetivo_actual):
		objetivo_actual = null
	
	if !objetivo_actual and !(enemigos_en_rango.is_empty()):
		objetivo_actual = enemigos_en_rango[0]

func _on_rango_defensor_entered(area: Area2D):
	if area.is_in_group("enemigos"):
		enemigos_en_rango.append(area)

func _on_rango_defensor_exited(area: Area2D):
	if(area in enemigos_en_rango):
		enemigos_en_rango.erase(area)
		if(objetivo_actual == area):
			objetivo_actual = null
			if(enemigos_en_rango.is_empty()):
				await get_tree().create_timer(.5).timeout
				ejecutar_animacion.emit("idle")

func _on_timer_timeout():
	if objetivo_actual and is_instance_valid(objetivo_actual):
		actualizar_vista.emit(objetivo_actual)
		ataque.emit()
		#atacar(objetivo_actual)
	else:
		temporizador.stop()
		
func ejecutar_ataque():
	if(objetivo_actual):
		atacar(objetivo_actual)

func atacar(enemigo_area: Area2D):
	var enemigo_raiz = enemigo_area.get_parent()
	
	# Accedemos al script del PathFollow2D (padre del Area2D) para restarle vida
	if enemigo_raiz.has_method("recibir_dano"):
		enemigo_raiz.recibir_dano(dano)
