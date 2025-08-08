extends Control

signal close_credits


func _on_close_credits_pressed() -> void:
	close_credits.emit()
