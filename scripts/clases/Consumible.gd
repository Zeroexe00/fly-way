extends Node
class_name Consumible

var consumibleName: String = ""
var score: int = 0
var speed: float = 0.0

func _init(_consumibleName: String = '', _score: int = 0, _speed: float = 5.0) -> void:
	consumibleName = _consumibleName
	score = _score
	speed = _speed

func _physics_process(delta):
	self.position.z -= speed * delta
	if self.position.z < -15:
		queue_free()
