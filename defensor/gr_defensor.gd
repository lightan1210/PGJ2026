extends AnimatedSprite2D

@export var logica_defensor: Defensor
var sprites: AnimatedSprite2D
var animaciones: AnimationPlayer
@export var colision: CollisionShape2D

func _ready():
	if(!logica_defensor):
		logica_defensor = get_parent()
	
	if(!colision):
		colision = $"../Area/Colision"
	logica_defensor.inicializar.connect(_on_inicializar)
	sprites = logica_defensor.find_child("Sprites")
	animaciones = logica_defensor.find_child("Animaciones")
	
	logica_defensor.ejecutar_animacion.connect(_on_ejecutar_animacion)
	logica_defensor.ataque.connect(_on_ataque)
	logica_defensor.actualizar_vista.connect(_on_actualizar_vista)
	
func _on_inicializar(_sprites: SpriteFrames, tiempo_espera: float, radio_observacion: float):
	sprites.speed_scale = sprites.speed_scale / logica_defensor.tiempo_espera
	animaciones.speed_scale = animaciones.speed_scale / logica_defensor.tiempo_espera
	sprite_frames = _sprites.duplicate()
	sprite_frames = _sprites
	
	colision.shape = colision.shape.duplicate()
	colision.shape.radius = radio_observacion
	
func _on_ejecutar_animacion(animacion: String):
	sprites.play(animacion)

func _on_ataque():
	sprites.play("ataque")
	animaciones.play("ataque")

func _on_actualizar_vista(enemigo: Area2D):
	if(enemigo.global_position.x > global_position.x):
		flip_h = true
	else:
		flip_h = false
