extends Node2D

@export var catalogo: CatalogoAnimales

var puestos: Array[Puesto] = []

var defensor
var logica_padre

func _ready():
	logica_padre = get_parent()
	for puesto in get_children():
		puestos.append(puesto)
	logica_padre.crear_defensor.connect(spawn)

func spawn(nombre_animal: String, puesto: Puesto):
	var datos_nuevo_defensor = catalogo.ANIMALES[nombre_animal].duplicate(true)
	var nuevo_defensor = load("res://defensor/defensor.tscn").instantiate()
	nuevo_defensor.global_position = puesto.global_position
	puesto.visible = false
	add_child(nuevo_defensor)
	nuevo_defensor.setup_recurso(datos_nuevo_defensor)
