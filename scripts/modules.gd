extends Node3D

@onready var level = $"../"
var speed = 8


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):
	position.z -= speed * delta
	if position.z < -15:
		level.spawnModule(position.z + (level.amount * level.offset))
		queue_free()


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("Player"):
		Global.score -= 50
		Global.hit = true
		Global.onceSound = true
		$"../../CharacterBody3D/HitTimer".start()
		
