extends Node3D

@export var wind_strength: float = 15.0
@export var wind_direction: Vector3 = Vector3(0, 1, -1) # viento hacia la derecha
@onready var trail_origin = $Node3D3

var time_passed := 0.0

func _process(delta):
	time_passed += delta
	var wind_offset = wind_direction * wind_strength * sin(time_passed) * 0.1
	trail_origin.position = wind_offset
