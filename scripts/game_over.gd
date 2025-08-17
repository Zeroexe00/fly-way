extends Control

signal restart

func _ready() -> void:
	$points.text = str(Global.score)


func _on_restart_pressed() -> void:
	restart.emit()
