extends Node

class_name Base

signal base_destruida

@export var resistencia_maxima: int = 5

var resistencia_actual: int :
	set(nueva_resistencia):
		resistencia_actual = nueva_resistencia
		if(!resistencia_actual):
			base_destruida.emit()
			EventBus.base_destruida.emit()
			print()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	resistencia_actual = resistencia_maxima
	EventBus.llegada_base.connect(_on_llegada_base)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _on_llegada_base(dano: int):
	print("Me danaron: ", dano, " puntos")
	resistencia_actual = max(0, resistencia_actual - dano)
