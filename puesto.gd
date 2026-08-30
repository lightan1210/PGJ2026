extends Node2D

class_name Puesto

func _ready() -> void:
	pass

func _on_area_input_event(_viewport: Node, event: InputEvent, _shape_idx: int):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		print("¡Clic izquierdo detectado!")
		EventBus.preparar_construccion.emit(self)
