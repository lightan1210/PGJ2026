extends Button

@export var miniatura: CompressedTexture2D
@export var animal: String

var logica_opciones_animales: OpcionesAnimales

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	logica_opciones_animales = get_parent()
	if(miniatura):
		$ImagenAnimal.texture = miniatura

func _on_pressed() -> void:
	if(miniatura):
		logica_opciones_animales.opcion_elegida.emit(animal)
	else:
		logica_opciones_animales.opcion_elegida.emit("CANCELAR")
