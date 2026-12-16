extends CharacterBody2D
@export var vida_maxima = 100
# Velocidad del enemigo
const VELOCIDAD = 100.0
const VELOCIDAD_PERSECUCION = 350.0
const VELOCIDAD_PATRULLA = 80.0
# Distancia mínima respecto al jugador
const DISTANCIA_MINIMA = 40.0

# Referencia al jugador que detectemos
var jugador_objetivo: CharacterBody2D = null


var vida_actual = 100
var direccion_patrulla = Vector2.ZERO
var esperando = false

func _on_area_deteccion_body_entered(body: Node2D) -> void:
	if body.name == "Jugador":
		jugador_objetivo = body
		esperando = false
		$TimerEspera.stop()
		$TimerPatrulla.stop()



func _on_area_deteccion_body_exited(body: Node2D) -> void:
	if body == jugador_objetivo:
		jugador_objetivo = null
		esperando = true
		velocity = Vector2.ZERO
		$TimerPatrulla.start()
		$TimerEspera.start()


func _physics_process(_delta):

	if esperando:
		velocity = Vector2.ZERO

	elif jugador_objetivo == null:

		# El enemigo patrulla
		velocity = direccion_patrulla * VELOCIDAD_PATRULLA

	else:

		# Calculamos la dirección hacia el jugador
		var direccion = global_position.direction_to(
			jugador_objetivo.global_position
		)

		# Calculamos la distancia al jugador
		var distancia = global_position.distance_to(
			jugador_objetivo.global_position
		)

		if distancia > DISTANCIA_MINIMA:
			velocity = direccion * VELOCIDAD_PERSECUCION
		else:
			velocity = Vector2.ZERO

	move_and_slide()


func _on_timer_patrulla_timeout() -> void:

	if jugador_objetivo == null:

		var numero = randi_range(0, 3)

		if numero == 0:
			direccion_patrulla = Vector2.UP

		elif numero == 1:
			direccion_patrulla = Vector2.DOWN

		elif numero == 2:
			direccion_patrulla = Vector2.LEFT

		else:
			direccion_patrulla = Vector2.RIGHT

		print("Nueva dirección: ", direccion_patrulla)


func _on_timer_espera_timeout() -> void:
	esperando = false
	$TimerPatrulla.start()
	
func recibir_dano(cantidad):
	vida_actual -= cantidad
	print("El enemigo recibió ", cantidad, " de daño")
	print("Vida restante: ", vida_actual)

	if vida_actual <= 0:
		morir()


func morir():
	print("¡El enemigo ha muerto!")
	queue_free()
