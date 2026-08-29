extends Sprite2D	

@export var enemigo_scene: PackedScene = preload("res://enemigo/enemigo.tscn")

@export var spawn_logico: Spawn

func _ready():
	if(!spawn_logico):
		spawn_logico = get_parent()
	spawn_logico.crear_enemigo.connect(_on_crear_enemigo)

func _on_crear_enemigo():
	var nuevo_enemigo = enemigo_scene.instantiate()
	spawn_logico.camino_enemigos.add_child(nuevo_enemigo)
