extends Node3D

@export var windTrail: PackedScene = null
@export var quantity: int = 0
@export var spawnInterval: float = 0.0


func _ready() -> void:
	spawnTrailRecursive(quantity)
	

func spawnTrailRecursive(recursion: int) -> void:
	var instanceWindTrail = windTrail.instantiate()
	add_child(instanceWindTrail)
	await get_tree().create_timer(spawnInterval).timeout
	if recursion > 0:
		spawnTrailRecursive(recursion - 1)
