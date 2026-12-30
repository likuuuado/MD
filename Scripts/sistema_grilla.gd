extends Node

@onready var nodoSuelo: TileMapLayer = $"../Entorno/Piso"

var limitesMapa: Rect2i


func _ready() -> void:
	limitesMapa = nodoSuelo.get_used_rect()
	print("Límites del mapa: ", limitesMapa)
	print(EstaDentroDelMapa(Vector2i(-3, -2)))
	print(EstaDentroDelMapa(Vector2i(0, 0)))
	print(EstaDentroDelMapa(Vector2i(100, 100)))
	print("Centro de la primera celda: ", ObtenerPosicionMundo(limitesMapa.position))
	var posicion = ObtenerPosicionMundo(Vector2i(-3, -2))
	print(ObtenerCeldaDesdePosicion(posicion))

func EstaDentroDelMapa(posicionCelda: Vector2i) -> bool:
	return limitesMapa.has_point(posicionCelda)

func ObtenerPosicionMundo(posicionCelda: Vector2i) -> Vector2:
	return nodoSuelo.to_global(nodoSuelo.map_to_local(posicionCelda))

func ObtenerCeldaDesdePosicion(posicionMundo: Vector2) -> Vector2i:
	return nodoSuelo.local_to_map(nodoSuelo.to_local(posicionMundo))
