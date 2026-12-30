extends Node

@onready var nodoSprite: Sprite2D = $"../Sprite2D"
@onready var controladorDireccion = $"../ControladorDireccion"


func _ready() -> void:
	controladorDireccion.direccionCambiada.connect(ActualizarOrientacion)
	ActualizarOrientacion(controladorDireccion.direccionActual)


func ActualizarOrientacion(nuevaDireccion: int) -> void:
	nodoSprite.rotation_degrees = nuevaDireccion * 45.0
