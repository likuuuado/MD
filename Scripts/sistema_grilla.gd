extends Node

@onready var nodoSuelo: TileMapLayer = $"../Entorno/Piso"
@onready var registroEntidades = $"../RegistroEntidades"

enum ResultadoMovimiento {
	Exito,
	EntidadNoRegistrada,
	CeldaFueraDelMapa,
	TerrenoNoTransitable,
	CeldaOcupada
}

var limitesMapa: Rect2i
var celdasTransitables: Dictionary = {}

func _ready() -> void:
	limitesMapa = nodoSuelo.get_used_rect()

	for posicionCelda in nodoSuelo.get_used_cells():
		celdasTransitables[posicionCelda] = true

	print("Límites del mapa: ", limitesMapa)
	print("Cantidad de celdas transitables: ", celdasTransitables.size())

	var celdas = nodoSuelo.get_used_cells()



func EstaDentroDelMapa(posicionCelda: Vector2i) -> bool:
	return limitesMapa.has_point(posicionCelda)


func EsTransitable(posicionCelda: Vector2i) -> bool:
	return celdasTransitables.has(posicionCelda)


func ObtenerPosicionMundo(posicionCelda: Vector2i) -> Vector2:
	return nodoSuelo.to_global(nodoSuelo.map_to_local(posicionCelda))


func ObtenerCeldaDesdePosicion(posicionMundo: Vector2) -> Vector2i:
	return nodoSuelo.local_to_map(nodoSuelo.to_local(posicionMundo))

func IntentarMoverEntidad(idEntidad: int, destino: Vector2i) -> ResultadoMovimiento:

	if not registroEntidades.EstaEntidadRegistrada(idEntidad):
		return ResultadoMovimiento.EntidadNoRegistrada

	if not EstaDentroDelMapa(destino):
		return ResultadoMovimiento.CeldaFueraDelMapa

	if not EsTransitable(destino):
		return ResultadoMovimiento.TerrenoNoTransitable

	var resultadoRegistro = registroEntidades.IntentarMoverEntidad(idEntidad, destino)

	match resultadoRegistro:
		registroEntidades.ResultadoRegistro.Exito:
			return ResultadoMovimiento.Exito

		registroEntidades.ResultadoRegistro.EntidadNoRegistrada:
			return ResultadoMovimiento.EntidadNoRegistrada

		registroEntidades.ResultadoRegistro.CeldaOcupada:
			return ResultadoMovimiento.CeldaOcupada

	return ResultadoMovimiento.CeldaOcupada
