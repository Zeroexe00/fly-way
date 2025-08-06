extends CharacterBody3D

@export var speed: float = 5.0
@export var vertical_speed: float = 5.0


func _physics_process(delta: float) -> void:
	var input_dir = Vector3.ZERO

	# Movimiento horizontal (X y Z)
	input_dir.x = Input.get_action_strength("move_right") - Input.get_action_strength("move_left")
	input_dir.z = Input.get_action_strength("move_forward") - Input.get_action_strength("move_backward")

	# Movimiento vertical (Y)
	var y_input = Input.get_action_strength("move_up") - Input.get_action_strength("move_down")

	# Convertir dirección a espacio global
	var direction = (transform.basis * input_dir).normalized()
	velocity.x = direction.x * speed
	velocity.z = direction.z * speed
	velocity.y = y_input * vertical_speed

	# Mover el cuerpo en 3D sin gravedad
	move_and_slide()
