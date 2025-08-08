extends Node3D

signal die

#func _process(delta: float) -> void:
#	if Global.score <= -250:


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("Player"):
		set_process(false)
		set_physics_process(false)
		die.emit()
