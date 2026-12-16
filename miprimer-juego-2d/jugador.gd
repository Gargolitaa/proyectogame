extends CharacterBody2D


const VELOCIDAD = 300.0
const VELOCIDAD_CORRER = 500.0
var ultima_direccion = Vector2.RIGHT
@onready var espada = $Espada


func _physics_process(_delta):
	
	
	# Detectar movimiento
	var direccion = Input.get_vector(
		"ui_left",
		"ui_right",
		"ui_up",
        "ui_down"
	)
	if direccion != Vector2.ZERO:
		ultima_direccion = direccion
		
	# Velocidad normal
	var velocidad_actual = VELOCIDAD

	# Detectar si estamos presionando Shift
	if Input.is_key_pressed(KEY_SHIFT):
		velocidad_actual = VELOCIDAD_CORRER

	# Aplicar movimiento
	velocity = direccion * velocidad_actual
	move_and_slide()
	# Atacar
	if Input.is_action_just_pressed("Atacar"):
		espada.position = ultima_direccion * 16
		espada.rotation = ultima_direccion.angle()
		espada.atacar()
