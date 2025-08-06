extends Consumible
class_name Chili

signal scored

@export var flamePoints: int = 0

func _ready() -> void:
	Consumible.new('Chili', 50, 5.0)
	
	
func setFireOn():
	if flamePoints <= 0:
		Global.is_flaming = false
		return
	await get_tree().create_timer(1).timeout
	flamePoints -= 1
	setFireOn()


func _on_area_3d_body_entered(_body: Node3D) -> void:
	if _body.is_in_group("Player"):
		Global.is_flaming = true
		Global.score += 50
		Global.crounch = true
		flamePoints = 30
		scored.emit()
		setFireOn()
		queue_free()
