
extends Node

signal direccionCambiada(nuevaDireccion: int)


enum Direccion {
	Arriba,
	ArribaDerecha,
	Derecha,
	AbajoDerecha,
	Abajo,
	AbajoIzquierda,
	Izquierda,
	ArribaIzquierda
}


var direccionActual: Direccion = Direccion.Abajo


func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("Arriba"):
		CambiarDireccion("Arriba")
	elif Input.is_action_just_pressed("Derecha"):
		CambiarDireccion("Derecha")
	elif Input.is_action_just_pressed("Abajo"):
		CambiarDireccion("Abajo")
	elif Input.is_action_just_pressed("Izquierda"):
		CambiarDireccion("Izquierda")


func CambiarDireccion(direccionSolicitada: String) -> void:
	var nuevaDireccion: Direccion = direccionActual

	match direccionActual:
		Direccion.Arriba:
			match direccionSolicitada:
				"Arriba": nuevaDireccion = Direccion.Arriba
				"Derecha": nuevaDireccion = Direccion.ArribaDerecha
				"Abajo": nuevaDireccion = Direccion.Abajo
				"Izquierda": nuevaDireccion = Direccion.ArribaIzquierda

		Direccion.ArribaDerecha:
			match direccionSolicitada:
				"Arriba": nuevaDireccion = Direccion.Arriba
				"Derecha": nuevaDireccion = Direccion.Derecha
				"Abajo": nuevaDireccion = Direccion.Abajo
				"Izquierda": nuevaDireccion = Direccion.Izquierda

		Direccion.Derecha:
			match direccionSolicitada:
				"Arriba": nuevaDireccion = Direccion.ArribaDerecha
				"Derecha": nuevaDireccion = Direccion.Derecha
				"Abajo": nuevaDireccion = Direccion.AbajoDerecha
				"Izquierda": nuevaDireccion = Direccion.Izquierda

		Direccion.AbajoDerecha:
			match direccionSolicitada:
				"Arriba": nuevaDireccion = Direccion.Arriba
				"Derecha": nuevaDireccion = Direccion.Derecha
				"Abajo": nuevaDireccion = Direccion.Abajo
				"Izquierda": nuevaDireccion = Direccion.Izquierda

		Direccion.Abajo:
			match direccionSolicitada:
				"Arriba": nuevaDireccion = Direccion.Arriba
				"Derecha": nuevaDireccion = Direccion.AbajoDerecha
				"Abajo": nuevaDireccion = Direccion.Abajo
				"Izquierda": nuevaDireccion = Direccion.AbajoIzquierda

		Direccion.AbajoIzquierda:
			match direccionSolicitada:
				"Arriba": nuevaDireccion = Direccion.Arriba
				"Derecha": nuevaDireccion = Direccion.Derecha
				"Abajo": nuevaDireccion = Direccion.Abajo
				"Izquierda": nuevaDireccion = Direccion.Izquierda

		Direccion.Izquierda:
			match direccionSolicitada:
				"Arriba": nuevaDireccion = Direccion.ArribaIzquierda
				"Derecha": nuevaDireccion = Direccion.Derecha
				"Abajo": nuevaDireccion = Direccion.AbajoIzquierda
				"Izquierda": nuevaDireccion = Direccion.Izquierda

		Direccion.ArribaIzquierda:
			match direccionSolicitada:
				"Arriba": nuevaDireccion = Direccion.Arriba
				"Derecha": nuevaDireccion = Direccion.Derecha
				"Abajo": nuevaDireccion = Direccion.Abajo
				"Izquierda": nuevaDireccion = Direccion.Izquierda

	if nuevaDireccion != direccionActual:
		direccionActual = nuevaDireccion
		direccionCambiada.emit(direccionActual)
		
	print(direccionActual)
