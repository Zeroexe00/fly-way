extends Node3D


var rng: RandomNumberGenerator = RandomNumberGenerator.new()

func _ready() -> void:
	rng.randomize()
	position = Vector3(rng.randi_range(-10, 10),rng.randi_range(0, 2), 80.0)

func _physics_process(delta: float) -> void:
	var t = Time.get_ticks_msec() / 1000.0
	position = Vector3(position.x, 0.85 + sin(t * 1) * 0.5, position.z - delta * (t / 2) )
	if position.z < -20.0:
		queue_free()
