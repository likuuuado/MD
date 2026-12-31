extends Node2D

#region Variables

@export var posicionInicial: Vector2i = Vector2i.ZERO

var posicionCeldaActual: Vector2i
var sistemaGrilla
var inicializacionExitosa: bool = false

#endregion

func Inicializar(nuevoSistemaGrilla) -> void:
	sistemaGrilla = nuevoSistemaGrilla
	posicionCeldaActual = posicionInicial

	var resultado = sistemaGrilla.IntentarRegistrarEntidad(
		get_instance_id(),
		posicionCeldaActual
	)

	match resultado:
		sistemaGrilla.ResultadoOperacion.Exito:
			global_position = sistemaGrilla.ObtenerPosicionMundo(
				posicionCeldaActual
			)
			inicializacionExitosa = true
			print("Jugador inicializado correctamente.")

		_:
			inicializacionExitosa = false
			push_error(
				"No se pudo inicializar el jugador. Resultado: %s" % resultado
			)
