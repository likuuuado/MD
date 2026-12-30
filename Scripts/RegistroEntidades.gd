extends Node

enum ResultadoRegistro {
	Exito,
	EntidadYaRegistrada,
	EntidadNoRegistrada,
	CeldaOcupada,
	CeldaLibre
}

var posicionesEntidades: Dictionary = {}
var ocupantesCeldas: Dictionary = {}

signal entidadDesregistrada(idEntidad: int)

var posicionCelda: Vector2i

func RegistrarEntidad(idEntidad: int, posicionCelda: Vector2i) -> ResultadoRegistro:

	if posicionesEntidades.has(idEntidad):
		return ResultadoRegistro.EntidadYaRegistrada

	if ocupantesCeldas.has(posicionCelda):
		return ResultadoRegistro.CeldaOcupada

	posicionesEntidades[idEntidad] = posicionCelda
	ocupantesCeldas[posicionCelda] = idEntidad

	return ResultadoRegistro.Exito

func DesregistrarEntidad(idEntidad: int) -> ResultadoRegistro:

	if not posicionesEntidades.has(idEntidad):
		return ResultadoRegistro.EntidadNoRegistrada

	var posicionCelda: Vector2i = posicionesEntidades[idEntidad]

	posicionesEntidades.erase(idEntidad)
	ocupantesCeldas.erase(posicionCelda)

	entidadDesregistrada.emit(idEntidad)

	return ResultadoRegistro.Exito

func EstaEntidadRegistrada(idEntidad: int) -> bool:

	return posicionesEntidades.has(idEntidad)

func LimpiarRegistro() -> void:

	posicionesEntidades.clear()
	ocupantesCeldas.clear()

func _ready() -> void:
	pass

func ObtenerCeldaEntidad(idEntidad: int) -> Dictionary:

	if not posicionesEntidades.has(idEntidad):
		return {
			"resultado": ResultadoRegistro.EntidadNoRegistrada,
			"valor": null
		}

	return {
		"resultado": ResultadoRegistro.Exito,
		"valor": posicionesEntidades[idEntidad]
	}


func ObtenerEntidadEnCelda(posicionCelda: Vector2i) -> Dictionary:

	if not ocupantesCeldas.has(posicionCelda):
		return {
			"resultado": ResultadoRegistro.CeldaLibre,
			"valor": null
		}

	return {
		"resultado": ResultadoRegistro.Exito,
		"valor": ocupantesCeldas[posicionCelda]
	}


func IntentarMoverEntidad(idEntidad: int, nuevaPosicion: Vector2i) -> ResultadoRegistro:

	if not posicionesEntidades.has(idEntidad):
		return ResultadoRegistro.EntidadNoRegistrada

	var posicionAnterior: Vector2i = posicionesEntidades[idEntidad]

	if posicionAnterior == nuevaPosicion:
		return ResultadoRegistro.Exito

	if ocupantesCeldas.has(nuevaPosicion):
		return ResultadoRegistro.CeldaOcupada

	ocupantesCeldas.erase(posicionAnterior)

	posicionesEntidades[idEntidad] = nuevaPosicion
	ocupantesCeldas[nuevaPosicion] = idEntidad

	return ResultadoRegistro.Exito
