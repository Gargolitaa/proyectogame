extends Node2D

@export var dano = 25

var atacando = false

func atacar():
	print("Intentando atacar. Estado: ", atacando)

	if atacando:
		print("Ataque bloqueado")
		return

	atacando = true

	var rotacion_original = rotation

	rotation = rotacion_original - deg_to_rad(45)

	var tween = create_tween()

	tween.tween_property(
		self,
		"rotation",
		rotacion_original + deg_to_rad(45),
		0.3
	)

	await tween.finished

	rotation = rotacion_original
	atacando = false
	for body in $AreaAtaque.get_overlapping_bodies():
		if body.is_in_group("Enemigos"):
			body.recibir_dano(dano)
	print("Ataque finalizado. Estado: ", atacando)

	# Esperar a que termine
	await tween.finished





func _on_timer_ataque_timeout() -> void:
	atacando = false
	print("Ataque finalizado")


func _on_area_ataque_body_entered(body: Node2D) -> void:
	pass
