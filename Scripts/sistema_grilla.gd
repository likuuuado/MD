
extends Node

#region Variables

@onready var nodoSuelo: TileMapLayer = $"../Entorno/Piso"
@onready var registroEntidades = $"../RegistroEntidades"

enum ResultadoOperacion {
	Exito,
	EntidadNoRegistrada,
	EntidadYaRegistrada,
	CeldaFueraDelMapa,
	TerrenoNoTransitable,
	CeldaOcupada
}

var limitesMapa: Rect2i
var celdasTransitables: Dictionary = {}

#endregion

func _ready() -> void:
	limitesMapa = nodoSuelo.get_used_rect()

	for posicionCelda in nodoSuelo.get_used_cells():
		celdasTransitables[posicionCelda] = true





#region Celdas

func EstaDentroDelMapa(posicionCelda: Vector2i) -> bool:
	return limitesMapa.has_point(posicionCelda)


func EsTransitable(posicionCelda: Vector2i) -> bool:
	return celdasTransitables.has(posicionCelda)


func ObtenerPosicionMundo(posicionCelda: Vector2i) -> Vector2:
	return nodoSuelo.to_global(nodoSuelo.map_to_local(posicionCelda))


func ObtenerCeldaDesdePosicion(posicionMundo: Vector2) -> Vector2i:
	return nodoSuelo.local_to_map(nodoSuelo.to_local(posicionMundo))

#endregion

#region Entidades

func IntentarRegistrarEntidad(
	idEntidad: int,
	posicionInicial: Vector2i
) -> ResultadoOperacion:

	if registroEntidades.EstaEntidadRegistrada(idEntidad):
		return ResultadoOperacion.EntidadYaRegistrada

	if not EstaDentroDelMapa(posicionInicial):
		return ResultadoOperacion.CeldaFueraDelMapa

	if not EsTransitable(posicionInicial):
		return ResultadoOperacion.TerrenoNoTransitable

	var resultadoRegistro = registroEntidades.RegistrarEntidad(
		idEntidad,
		posicionInicial
	)

	match resultadoRegistro:
		registroEntidades.ResultadoRegistro.Exito:
			return ResultadoOperacion.Exito
		registroEntidades.ResultadoRegistro.EntidadYaRegistrada:
			return ResultadoOperacion.EntidadYaRegistrada
		registroEntidades.ResultadoRegistro.CeldaOcupada:
			return ResultadoOperacion.CeldaOcupada

	return ResultadoOperacion.CeldaOcupada


func IntentarMoverEntidad(
	idEntidad: int,
	destino: Vector2i
) -> ResultadoOperacion:

	if not registroEntidades.EstaEntidadRegistrada(idEntidad):
		return ResultadoOperacion.EntidadNoRegistrada

	if not EstaDentroDelMapa(destino):
		return ResultadoOperacion.CeldaFueraDelMapa

	if not EsTransitable(destino):
		return ResultadoOperacion.TerrenoNoTransitable

	var resultadoRegistro = registroEntidades.IntentarMoverEntidad(
		idEntidad,
		destino
	)

	match resultadoRegistro:
		registroEntidades.ResultadoRegistro.Exito:
			return ResultadoOperacion.Exito
		registroEntidades.ResultadoRegistro.EntidadNoRegistrada:
			return ResultadoOperacion.EntidadNoRegistrada
		registroEntidades.ResultadoRegistro.CeldaOcupada:
			return ResultadoOperacion.CeldaOcupada

	return ResultadoOperacion.CeldaOcupada

#endregion
