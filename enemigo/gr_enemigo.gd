extends Sprite2D

@export var logica_enemigo: Enemigo
@export var animaciones: AnimationPlayer

var barra_vida: ProgressBar
var valor_vida: Label
var ultima_x = 0.0

func _ready() -> void:
	if(!logica_enemigo):
		logica_enemigo = get_parent()
		animaciones = logica_enemigo.find_child("Animaciones")
	
	barra_vida = $Vida
	barra_vida.max_value = logica_enemigo.vida_maxima
	barra_vida.value = barra_vida.max_value
	valor_vida = $VidaCantidad
	valor_vida.text = str(barra_vida.value)
	
	logica_enemigo.llegada_base.connect(_on_llegada_base)
	
	logica_enemigo.actualizar_vida.connect(_on_actualizar_vida)
	
	logica_enemigo.mirar_derecha.connect(_on_mirar_derecha)
	
func _process(_delta: float):
	
	var movimiento_x = global_position.x - ultima_x
	ultima_x = global_position.x
	if movimiento_x < 0:
		flip_h = true
	elif movimiento_x > 0:
		flip_h = false

func _on_llegada_base(dano: int):
	print("danar hogar en ", dano, " puntos")
	#await animaciones.play("muerte")
	queue_free()

func _on_actualizar_vida(nueva_vida: int):
	barra_vida.value = nueva_vida
	valor_vida.text = str(nueva_vida)

func _on_mirar_derecha(derecha: bool):
	flip_h = derecha
