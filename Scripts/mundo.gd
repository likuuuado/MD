extends Node2D

@onready var sistemaGrilla = $SistemaGrilla
@onready var jugador = $Entidades/Player
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	jugador.Inicializar(sistemaGrilla)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
