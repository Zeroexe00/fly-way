extends Node3D



#func _process(delta: float) -> void:
#	if Global.score <= -250:
func _ready() -> void:
	$UI/Label2.text = tr("ui_score")
